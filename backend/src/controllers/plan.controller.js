import prisma from '../config/db.config.js';

// Using MembershipPlan model from Prisma schema
// Field mappings:
// - name -> plan_name
// - description -> plan_description
// - validity (days) -> duration_days
// - price (decimal) -> price_cents (int cents)
// - currency -> currency
// - active (boolean) -> status (ACTIVE/INACTIVE)

// Get all plans
export const getPlans = async (req, res, next) => {
  try {
    const plans = await prisma.membershipPlan.findMany();
    res.json(plans);
  } catch (err) {
    next(err);
  }
};

// Get plan by ID (MembershipPlan.id is a string/cuid)
export const getPlanById = async (req, res, next) => {
  try {
    const { id } = req.params;
    const plan = await prisma.membershipPlan.findUnique({ where: { id } });
    if (!plan) return res.status(404).json({ message: 'Plan not found' });
    res.json(plan);
  } catch (err) {
    next(err);
  }
};

// Create a new membership plan
export const createPlan = async (req, res, next) => {
  try {
    const {
      name,
      description,
      validity, // in days
      price, // decimal (e.g. 499.99)
      currency,
      active,
      status,
    } = req.body;

    const priceCents = price !== undefined && price !== null ? Math.round(Number(price) * 100) : undefined;
    const durationDays = validity !== undefined && validity !== null ? Number(validity) : undefined;
    const finalStatus = typeof status === 'string' ? status.toUpperCase() : (active === undefined ? undefined : (active ? 'ACTIVE' : 'INACTIVE'));

    const data = {
      ...(name !== undefined && { plan_name: name }),
      ...(description !== undefined && { plan_description: description }),
      ...(durationDays !== undefined && { duration_days: durationDays }),
      ...(priceCents !== undefined && { price_cents: priceCents }),
      ...(currency !== undefined && { currency }),
      ...(finalStatus !== undefined && { status: finalStatus }),
    };

    const plan = await prisma.membershipPlan.create({ data });
    res.json(plan);
  } catch (err) {
    next(err);
  }
};

// Update a membership plan (partial updates allowed)
export const updatePlan = async (req, res, next) => {
  try {
    const { id } = req.params;
    const {
      name,
      description,
      validity,
      price,
      currency,
      active,
      status,
    } = req.body;

    const data = {};
    if (name !== undefined) data.plan_name = name;
    if (description !== undefined) data.plan_description = description;
    if (validity !== undefined) data.duration_days = Number(validity);
    if (price !== undefined) data.price_cents = Math.round(Number(price) * 100);
    if (currency !== undefined) data.currency = currency;

    if (typeof status === 'string') data.status = status.toUpperCase();
    else if (active !== undefined) data.status = active ? 'ACTIVE' : 'INACTIVE';

    const updated = await prisma.membershipPlan.update({ where: { id }, data });
    res.json(updated);
  } catch (err) {
    next(err);
  }
};

// Delete a membership plan
export const deletePlan = async (req, res, next) => {
  try {
    const { id } = req.params;
    await prisma.membershipPlan.delete({ where: { id } });
    res.json({ success: true });
  } catch (err) {
    next(err);
  }
};
