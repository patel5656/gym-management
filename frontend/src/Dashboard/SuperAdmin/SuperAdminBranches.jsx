import React, { useState, useEffect, useCallback, useMemo } from 'react'; // useMemo imported
import { FaEye, FaEdit, FaTrashAlt } from 'react-icons/fa';

// --- CONFIGURATION ---
const API_BASE_URL = 'http://localhost:5000/api/branches';

// ====================================================================
// --- HELPER COMPONENTS: Avatar and BranchForm ---
// ====================================================================

// Helper function for avatar bg color
const getInitialColor = (initials) => {
  const colors = ['#6EB2CC', '#F4B400', '#E84A5F', '#4ECDC4', '#96CEB4', '#FFEAA7'];
  const code = (initials && initials.charCodeAt && initials.charCodeAt(0)) || 65;
  return colors[code % colors.length];
};

/** Avatar circle helper (Updated to support image URL) */
const Avatar = ({ initials, imageUrl }) => {
  // Check if an image URL is provided. If yes, render the image.
  if (imageUrl) {
    return (
      <img
        src={imageUrl}
        alt={`${initials} avatar`}
        className="rounded-circle"
        style={{ width: 32, height: 32, objectFit: 'cover' }}
        onError={(e) => { 
          e.target.style.display = 'none'; 
        }}
      />
    );
  }

  // Fallback to initials circle
  const bg = getInitialColor(initials);
  return (
    <div
      className="rounded-circle text-white d-flex align-items-center justify-content-center"
      style={{ width: 32, height: 32, fontSize: '0.85rem', fontWeight: 'bold', backgroundColor: bg }}
    >
      {initials}
    </div>
  );
};

/** Unified Form for add/view/edit (No changes here, assuming it works fine) */
const BranchForm = ({ mode, branch, onCancel, onSubmit }) => {
  const isView = mode === 'view';

  const handleSubmit = (e) => {
    e.preventDefault();
    if (isView) {
      onCancel();
      return;
    }
    
    // Get all form data entries
    const fd = new FormData(e.currentTarget);
    const payload = Object.fromEntries(fd.entries());

    // 💡 Get the actual file object for the image upload
    const fileInput = e.currentTarget.elements.avatar;
    const imageFile = fileInput.files[0];

    // Normalize nested fields for submission
    const result = {
      ...(branch?.id && { id: branch.id }),
      name: payload.name,
      code: payload.code,
      address: payload.address,
      
      // Manager object is created for the backend's JSON string parsing
      manager: { 
        name: payload.managerName || '', 
        role: 'Branch Manager', 
        // Generates initials for avatar display
        initials: (payload.managerName || 'NA').split(' ').map(s => s[0]).join('').slice(0,2).toUpperCase() 
      },
      
      phone: payload.phone,
      email: payload.email,
      
      // Status check for boolean toggle
      status: payload.statusToggle === 'on' ? 'Active' : 'Inactive',
      
      // Hours object is created for the backend's JSON string parsing
      hours: {
        weekdays: { from: payload.wdFrom, to: payload.wdTo },
        saturday: { from: payload.satFrom, to: payload.satTo },
        sunday: { from: payload.sunFrom, to: payload.sunTo },
      },
      
      username: payload.username,
      password: payload.password, 
      
      // Add the image file object to the result payload
      avatar: imageFile || null,
      existingAvatarUrl: branch?.avatarUrl || null,
    };
    
    onSubmit(result);
  };

  const initialActive = (branch?.status || 'Inactive') === 'Active';
  
  // Use manager's name from nested structure or fallback
  const currentManagerName = branch?.manager?.name || '';

  return (
    <form onSubmit={handleSubmit}>
      {/* Form fields remain the same */}
      
      {/* ... (All form content is unchanged for brevity) ... */}

      {/* Row 1: Branch Name & Code */}
      <div className="row mb-3 g-3">
        <div className="col-12 col-md-6">
          <label className="form-label">Branch Name <span className="text-danger">*</span></label>
          <input
            name="name"
            type="text"
            className="form-control rounded-3"
            placeholder="Enter branch name"
            defaultValue={branch?.name || ''}
            readOnly={isView}
            required
          />
        </div>
        <div className="col-12 col-md-6">
          <label className="form-label">Code <span className="text-danger">*</span></label>
          <input
            name="code"
            type="text"
            className="form-control rounded-3"
            placeholder="Enter branch code"
            defaultValue={branch?.code || ''}
            readOnly={isView}
            required
          />
        </div>
      </div>

      {/* Address & Manager */}
      <div className="row mb-3 g-3">
        <div className="col-12 col-md-6">
          <label className="form-label">Address <span className="text-danger">*</span></label>
          <input
            name="address"
            type="text"
            className="form-control rounded-3"
            placeholder="Enter full address"
            defaultValue={branch?.address || ''}
            readOnly={isView}
            required
          />
        </div>
        <div className="col-12 col-md-6">
          <label className="form-label">Manager <span className="text-danger">*</span></label>
          <input
            name="managerName" // Used to extract name into the manager object
            type="text"
            className="form-control rounded-3"
            placeholder="Enter manager name"
            defaultValue={currentManagerName}
            readOnly={isView}
            required
          />
        </div>
      </div>

      {/* Phone & Email */}
      <div className="row mb-3 g-3">
        <div className="col-12 col-md-6">
          <label className="form-label">Phone Number</label>
          <input
            name="phone"
            type="tel"
            className="form-control rounded-3"
            placeholder="e.g., +1 555-123-4567"
            defaultValue={branch?.phone || ''}
            readOnly={isView}
          />
        </div>
        <div className="col-12 col-md-6">
          <label className="form-label">Email</label>
          <input
            name="email"
            type="email"
            className="form-control rounded-3"
            placeholder="e.g., contact@branch.com"
            defaultValue={branch?.email || ''}
            readOnly={isView}
          />
        </div>
      </div>

      {/* Login Information */}
      <h6 className="mb-3 fw-semibold">Login Information</h6>
      <div className="row mb-3 g-3">
        <div className="col-md-6">
          <label className="form-label">Username *</label>
          <input name="username" type="text" className="form-control rounded-3" defaultValue={branch?.username || ''} readOnly={isView} required={!isView && mode === 'add'}/>
          </div>
        <div className="col-md-6">
          <label className="form-label">Password *</label>
          <input name="password" type="password" className="form-control rounded-3" defaultValue="" placeholder={mode === 'edit' ? 'Leave blank to keep current password' : 'Enter password'} readOnly={isView} required={!isView && mode === 'add'}/>
        </div>
        <div className="col-md-6">
          <label className="form-label">Display Image</label>
          {/* 💡 Name 'avatar' is used in BranchForm for file extraction */}
          <input name="avatar" type="file" className="form-control rounded-3" disabled={isView} />
        </div>
      </div>

      {/* Operating Hours */}
      <div className="mb-4">
        <h6 className="fw-semibold mb-3">Operating Hours</h6>
        <div className="row g-3">
          <div className="col-12">
            <label className="form-label d-block">Weekdays (Mon - Fri)</label>
            <div className="d-flex flex-wrap align-items-center gap-2">
              <input
                name="wdFrom"
                type="time"
                className="form-control form-control-sm rounded-3"
                style={{ maxWidth: '120px' }}
                defaultValue={branch?.hours?.weekdays?.from || '06:00'}
                readOnly={isView}
              />
              <span>to</span>
              <input
                name="wdTo"
                type="time"
                className="form-control form-control-sm rounded-3"
                style={{ maxWidth: '120px' }}
                defaultValue={branch?.hours?.weekdays?.to || '22:00'}
                readOnly={isView}
              />
            </div>
          </div>
          <div className="col-12 col-md-6">
            <label className="form-label d-block">Saturday</label>
            <div className="d-flex flex-wrap align-items-center gap-2">
              <input
                name="satFrom"
                type="time"
                className="form-control form-control-sm rounded-3"
                style={{ maxWidth: '120px' }}
                defaultValue={branch?.hours?.saturday?.from || '07:00'}
                readOnly={isView}
              />
              <span>to</span>
              <input
                name="satTo"
                type="time"
                className="form-control form-control-sm rounded-3"
                style={{ maxWidth: '120px' }}
                defaultValue={branch?.hours?.saturday?.to || '21:00'}
                readOnly={isView}
              />
            </div>
          </div>
          <div className="col-12 col-md-6">
            <label className="form-label d-block">Sunday</label>
            <div className="d-flex flex-wrap align-items-center gap-2">
              <input
                name="sunFrom"
                type="time"
                className="form-control form-control-sm rounded-3"
                style={{ maxWidth: '120px' }}
                defaultValue={branch?.hours?.sunday?.from || '08:00'}
                readOnly={isView}
              />
              <span>to</span>
              <input
                name="sunTo"
                type="time"
                className="form-control form-control-sm rounded-3"
                style={{ maxWidth: '120px' }}
                defaultValue={branch?.hours?.sunday?.to || '20:00'}
                readOnly={isView}
              />
            </div>
          </div>
        </div>
      </div>

      {/* Status */}
      <div className="mb-4">
        <div className="d-flex align-items-center">
          <label className="form-label me-3 mb-0">Status</label>
          <div className="form-check form-switch">
            <input
              name="statusToggle"
              type="checkbox"
              className="form-check-input"
              id="statusToggle"
              defaultChecked={initialActive}
              disabled={isView}
            />
            <label className="form-check-label ms-2" htmlFor="statusToggle">
              {initialActive ? 'Active' : 'Inactive'}
            </label>
          </div>
        </div>
      </div>

      {/* Buttons */}
      <div className="d-flex flex-column flex-sm-row justify-content-end gap-2 mt-4">
        <button type="button" className="btn btn-outline-secondary px-4 py-2" onClick={onCancel}>Close</button>
        {!isView && (
          <button
            type="submit"
            className="btn"
            style={{ backgroundColor: '#6EB2CC', color: 'white', border: 'none', borderRadius: '8px', padding: '10px 20px', fontWeight: 500 }}
          >
            {mode === 'add' ? 'Save Branch' : 'Update Branch'}
          </button>
        )}
      </div>
    </form>
  );
};


// ====================================================================
// --- MAIN COMPONENT: SuperAdminBranches ---
// ====================================================================

const SuperAdminBranches = () => {
  // State for data
  const [branches, setBranches] = useState([]); 
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  // 💡 NEW STATE: Search/Filter
  const [searchTerm, setSearchTerm] = useState('');

  // State for modals/interactions
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [isDeleteModalOpen, setIsDeleteModalOpen] = useState(false);
  const [modalType, setModalType] = useState('add');
  const [selectedBranch, setSelectedBranch] = useState(null);

  // --- API Handlers: GET (FETCH) ---

  const fetchBranches = useCallback(async () => {
    setLoading(true);
    setError(null);
    
    try {
      const response = await fetch(API_BASE_URL);
      
      if (!response.ok) {
        throw new Error(`Failed to fetch branches. Status: ${response.status}`);
      }
      
      const data = await response.json();
      let branchesArray = Array.isArray(data) ? data : data?.data; 

      if (!Array.isArray(branchesArray)) {
          branchesArray = [];
      }
      
      setBranches(branchesArray); 
      
    } catch (err) {
      console.error("Fetch Error:", err);
      setError(err.message || "Failed to fetch branches. Is the backend running?");
      setBranches([]);
    } finally {
      setLoading(false);
    }
  }, []);

  // Effect to fetch data on component mount
  useEffect(() => {
    fetchBranches();
  }, [fetchBranches]);

  // 💡 FILTER LOGIC: useMemo का उपयोग करके filteredBranches बनाएं
  const filteredBranches = useMemo(() => {
    if (!searchTerm) {
      return branches; // अगर सर्च टर्म खाली है, तो पूरा एरे रिटर्न करें
    }

    const lowerCaseSearch = searchTerm.toLowerCase();

    return branches.filter(branch => {
      // ब्रांच का नाम, कोड, मैनेजर का नाम और एड्रेस में सर्च करें
      const nameMatch = branch.name?.toLowerCase().includes(lowerCaseSearch);
      const codeMatch = branch.code?.toLowerCase().includes(lowerCaseSearch);
      const managerMatch = branch.manager?.name?.toLowerCase().includes(lowerCaseSearch);
      const addressMatch = branch.address?.toLowerCase().includes(lowerCaseSearch);
      
      return nameMatch || codeMatch || managerMatch || addressMatch;
    });
  }, [branches, searchTerm]);


  // --- Modal & Utility Handlers and CRUD Operations ---
  
  const handleAddNew = () => {
    setModalType('add');
    setSelectedBranch(null);
    setIsModalOpen(true);
  };

  const handleView = (branch) => {
    setModalType('view');
    setSelectedBranch(branch);
    setIsModalOpen(true);
  };

  const handleEdit = (branch) => {
    setModalType('edit');
    setSelectedBranch(branch);
    setIsModalOpen(true);
  };

  const handleDeleteClick = (branch) => {
    setSelectedBranch(branch);
    setIsDeleteModalOpen(true);
  };

  const closeModal = () => {
    setIsModalOpen(false);
    setSelectedBranch(null);
  };

  const closeDeleteModal = () => {
    setIsDeleteModalOpen(false);
    setSelectedBranch(null);
  };

  useEffect(() => {
    document.body.style.overflow = (isModalOpen || isDeleteModalOpen) ? 'hidden' : 'unset';
    return () => { document.body.style.overflow = 'unset'; };
  }, [isModalOpen, isDeleteModalOpen]);

  const confirmDelete = async () => {
    if (selectedBranch?.id) {
      try {
        const response = await fetch(`${API_BASE_URL}/${selectedBranch.id}`, {
          method: 'DELETE',
        });

        if (!response.ok) {
          const errorText = await response.text();
          throw new Error(`Failed to delete branch. Server response: ${errorText}`);
        }

        alert(`Branch "${selectedBranch.name}" has been deleted successfully.`);
        fetchBranches(); // Re-fetch data
      } catch (err) {
        console.error("Delete error:", err);
        alert(`Error deleting branch: ${err.message}`);
      }
    }
    setIsDeleteModalOpen(false);
    setSelectedBranch(null);
  };

  const handleBranchSubmit = async (payload) => {
    const isEditing = modalType === 'edit';
    const url = isEditing ? `${API_BASE_URL}/${payload.id}` : API_BASE_URL;
    const method = isEditing ? 'PUT' : 'POST';

    // Use FormData for file upload
    const formData = new FormData();

    for (const key in payload) {
        if (key === 'id' || key === 'existingAvatarUrl') continue; 

        if (key === 'manager' || key === 'hours') {
            // Complex objects like manager and hours must be stringified for the backend to parse them correctly.
            formData.append(key, JSON.stringify(payload[key]));
        } else if (key === 'avatar') {
            if (payload[key] instanceof File) {
            // Append the actual file object. The backend expects the field name 'branch_image' from multer/cloudinary.
              formData.append('branch_image', payload[key]); 
            } else if (isEditing && payload.existingAvatarUrl) {
              // If editing and no new file is uploaded, retain the existing URL (for the backend logic)
              formData.append('avatarUrl', payload.existingAvatarUrl);
            }
        } else if (key === 'password' && isEditing && payload[key] === '') {
            // Skip empty password field during edit mode
            continue;
        } else if (key !== 'managerName') { // managerName is only for frontend form logic
            formData.append(key, payload[key]);
        }
    }


    try {
      const response = await fetch(url, {
        method: method,
        // Content-Type header is NOT set here; the browser handles it for FormData.
        body: formData,
      });

      if (!response.ok) {
        const errorData = await response.json().catch(() => ({ message: response.statusText }));
        throw new Error(`API call failed: ${errorData.message || response.statusText}`);
      }

      alert(`${isEditing ? 'Branch updated' : 'New branch added'} successfully!`);
      fetchBranches(); // Re-fetch data
      closeModal();
    } catch (err) {
      console.error("Submission error:", err);
      alert(`Error: ${err.message}`);
    }
  };

  const getStatusBadge = (status) => {
    const badgeClasses = {
      Active: "bg-success-subtle text-success-emphasis",
      Inactive: "bg-danger-subtle text-danger-emphasis",
      Maintenance: "bg-warning-subtle text-warning-emphasis",
    };
    return (
      <span className={`badge rounded-pill ${badgeClasses[status] || 'bg-secondary'} px-3 py-1`}>
        {status}
      </span>
    );
  };

  const getModalTitle = () => {
    switch (modalType) {
      case 'add': return 'Add New Branch';
      case 'edit': return 'Edit Branch';
      case 'view': return 'Branch Details';
      default: return 'Branch Management';
    }
  };

  // --- Render Logic for Loading/Error ---

  if (loading) {
    return (
      <div className="p-3 text-center">
        <div className="spinner-border text-primary" role="status">
          <span className="visually-hidden">Loading...</span>
        </div>
        <p className="mt-2">Loading branch data...</p>
      </div>
    );
  }

  if (error && branches.length === 0) {
    return (
      <div className="p-3 text-center text-danger">
        <h4>Error! 🛑</h4>
        <p>{error}</p>
        <button className="btn btn-outline-primary" onClick={fetchBranches}>Try Again</button>
      </div>
    );
  }


  return (
    <div className="p-3 p-md-2">
      {/* Header */}
      <div className="row mb-4 align-items-center">
        <div className="col-12 col-lg-8 mb-3 mb-lg-0">
          <h2 className="fw-bold h3 h2-md">Branch Management</h2>
          <p className="text-muted mb-0">Manage all gym branches, their information, and operational details. (Total: {branches.length}, Showing: {filteredBranches.length})</p>
        </div>
        <div className="col-12 col-lg-4 text-lg-end">
          <button
            className="btn w-100 w-lg-auto"
            style={{ backgroundColor: '#6EB2CC', color: 'white', border: 'none', borderRadius: '8px', padding: '10px 20px', fontSize: '1rem', fontWeight: '500' }}
            onClick={handleAddNew}
          >
            <i className="fas fa-plus me-2"></i> Add New Branch
          </button>
        </div>
      </div>

      {/* Search & Actions (UPDATED) */}
      <div className="row mb-4 g-3">
        <div className="col-12 col-md-6 col-lg-5">
          <div className="input-group">
            <span className="input-group-text bg-light border">
              <i className="fas fa-search text-muted"></i>
            </span>
            {/* 💡 SEARCH INPUT ADDED */}
            <input 
              type="text" 
              className="form-control border" 
              placeholder="Search by Branch Name, Code, Manager..." 
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
            />
          </div>
        </div>
        <div className="col-6 col-md-3 col-lg-2">
          <button className="btn btn-outline-secondary w-100">
            <i className="fas fa-filter me-1"></i> Filter
          </button>
        </div>
        <div className="col-6 col-md-3 col-lg-2">
          <button className="btn btn-outline-secondary w-100">
            <i className="fas fa-file-export me-1"></i> Export
          </button>
        </div>
      </div>

      {/* Table */}
      <div className="card shadow-sm border-0">
        <div className="table-responsive">
          <table className="table table-hover align-middle mb-0">
            <thead className="bg-light">
              <tr>
                <th className="fw-semibold">BRANCH NAME</th>
                <th className="fw-semibold">CODE</th>
                <th className="fw-semibold">ADDRESS</th>
                <th className="fw-semibold">MANAGER</th>
                <th className="fw-semibold">STATUS</th>
                <th className="fw-semibold text-center">ACTIONS</th>
              </tr>
            </thead>
            <tbody>
              {/* 💡 filteredBranches का उपयोग करें */}
              {filteredBranches.map((branch) => (
                <tr key={branch.id} className="hover-row" style={{ cursor: 'pointer' }}>
                  <td onClick={() => handleView(branch)}><strong>{branch.name}</strong></td>
                  <td onClick={() => handleView(branch)}>{branch.code}</td>
                  <td onClick={() => handleView(branch)}><small className="text-muted d-block">{branch.address}</small></td>
                  
                  {/* Manager Display Logic (Avatar updated to use imageUrl) */}
                  <td onClick={() => handleView(branch)}>
                    <div className="d-flex align-items-center gap-2">
                      <Avatar 
                          initials={branch.manager?.initials || 'NA'}
                          imageUrl={branch.avatarUrl} // Pass the image URL here
                      />
                      <div>
                        <div><strong>{branch.manager?.name || 'N/A'}</strong></div>
                        <div><small className="text-muted">{branch.manager?.role || 'Branch Manager'}</small></div>
                      </div>
                    </div>
                  </td>
                  
                  <td onClick={() => handleView(branch)}>{getStatusBadge(branch.status)}</td>
                  
                  <td className="text-center">
                    <div className="d-flex justify-content-center gap-1">
                      <button className="btn btn-sm btn-outline-secondary" title="View" onClick={(e) => { e.stopPropagation(); handleView(branch); }}>
                        <FaEye size={14} />
                      </button>
                      <button className="btn btn-sm btn-outline-primary" title="Edit" onClick={(e) => { e.stopPropagation(); handleEdit(branch); }}>
                        <FaEdit size={14} />
                      </button>
                      <button className="btn btn-sm btn-outline-danger" title="Delete" onClick={(e) => { e.stopPropagation(); handleDeleteClick(branch); }}>
                        <FaTrashAlt size={14} />
                      </button>
                    </div>
                  </td>
                </tr>
              ))}
              {filteredBranches.length === 0 && !loading && !error && (
                 <tr><td colSpan="6" className="text-center py-4 text-muted">No branches match your search criteria.</td></tr>
              )}
            </tbody>
          </table>
        </div>
      </div>

      {/* MAIN MODAL */}
      {isModalOpen && (
        <div className="modal fade show" tabIndex="-1" style={{ display: 'block', backgroundColor: 'rgba(0,0,0,0.5)' }} onClick={closeModal}>
          <div className="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable" onClick={(e) => e.stopPropagation()}>
            <div className="modal-content">
              <div className="modal-header border-0 pb-0">
                <h5 className="modal-title fw-bold">{getModalTitle()}</h5>
                <button type="button" className="btn-close" onClick={closeModal}></button>
              </div>
              <div className="modal-body p-3 p-md-4">
                <BranchForm
                  mode={modalType}
                  branch={selectedBranch}
                  onCancel={closeModal}
                  onSubmit={handleBranchSubmit}
                />
              </div>
            </div>
          </div>
        </div>
      )}

      {/* DELETE CONFIRMATION MODAL */}
      {isDeleteModalOpen && (
        <div className="modal fade show" tabIndex="-1" style={{ display: 'block', backgroundColor: 'rgba(0,0,0,0.5)' }} onClick={closeDeleteModal}>
          <div className="modal-dialog modal-dialog-centered" onClick={(e) => e.stopPropagation()}>
            <div className="modal-content">
              <div className="modal-header border-0 pb-0">
                <h5 className="modal-title fw-bold">Confirm Deletion</h5>
                <button type="button" className="btn-close" onClick={closeDeleteModal}></button>
              </div>
              <div className="modal-body text-center py-4">
                <div className="display-6 text-danger mb-3"><i className="fas fa-exclamation-triangle"></i></div>
                <h5>Are you sure?</h5>
                <p className="text-muted">
                  This will permanently delete <strong>{selectedBranch?.name}</strong>.<br />This action cannot be undone.
                </p>
              </div>
              <div className="modal-footer border-0 justify-content-center pb-4">
                <button type="button" className="btn btn-outline-secondary px-4" onClick={closeDeleteModal}>Cancel</button>
                <button type="button" className="btn btn-danger px-4" onClick={confirmDelete}>Delete</button>
              </div>
            </div>
          </div>
        </div>
      )}
    </div>
  );
};

export default SuperAdminBranches;