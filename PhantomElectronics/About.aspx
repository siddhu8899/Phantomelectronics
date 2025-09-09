<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="Server">
    <div class="container my-5">
        <!-- Company Overview Section -->
        <div class="row mb-5">
            <div class="col-lg-6">
                <h2 class="display-4 fw-bold mb-4 text-primary">About Phantom Electronics</h2>
                <p class="lead">Your premier destination for cutting-edge electronics and innovative technology solutions.</p>
                <p>Founded in 2023, Phantom Electronics has quickly established itself as a trusted name in the electronics e-commerce space. We specialize in bringing the latest gadgets and tech innovations to customers at competitive prices, backed by exceptional service and support.</p>
                <p>Our mission is to make technology accessible to everyone while maintaining the highest standards of quality and customer satisfaction.</p>
            </div>
            <div class="col-lg-6">
                <div class="card border-0 shadow-sm h-100">
                    <div class="card-body p-4 d-flex align-items-center justify-content-center">
                        <div class="text-center">
                            <i class="bi bi-lightning-charge display-1 text-primary mb-3"></i>
                            <h3>Our Development Journey</h3>
                            <p>This e-commerce platform was developed by our talented team of student developers as part of an academic project, combining modern web technologies with user-centered design principles.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Development Team Section -->
        <div class="row mb-5">
            <div class="col-12">
                <h2 class="display-5 fw-bold mb-4 text-center">Meet Our Development Team</h2>
                <p class="text-center mb-5">A dedicated group of student developers who brought Phantom Electronics to life</p>
                
                <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
                    <!-- Team Member 1 -->
                    <div class="col">
                        <div class="card team-card h-100 border-0 shadow-sm">
                            <div class="card-body text-center p-4">
                                <div class="team-img mx-auto mb-3">
                                    <i class="bi bi-person-circle display-4 text-primary"></i>
                                </div>
                                <h4 class="card-title">Yusuf Adekunbi</h4>
                                <h6 class="text-muted mb-3">Project Lead & Backend Developer</h6>
                                <p class="card-text">Led project documentation and wireframe design. Developed core backend functionality and database integration.</p>
                                <p class="text-muted small">Student ID: 8987626</p>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Team Member 2 -->
                    <div class="col">
                        <div class="card team-card h-100 border-0 shadow-sm">
                            <div class="card-body text-center p-4">
                                <div class="team-img mx-auto mb-3">
                                    <i class="bi bi-person-circle display-4 text-primary"></i>
                                </div>
                                <h4 class="card-title">Fuhad Adegbenro</h4>
                                <h6 class="text-muted mb-3">Frontend Developer</h6>
                                <p class="card-text">Designed and implemented the Default and Products pages, ensuring seamless user experience and responsive design.</p>
                                <p class="text-muted small">Student ID: 8928197</p>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Team Member 3 -->
                    <div class="col">
                        <div class="card team-card h-100 border-0 shadow-sm">
                            <div class="card-body text-center p-4">
                                <div class="team-img mx-auto mb-3">
                                    <i class="bi bi-person-circle display-4 text-primary"></i>
                                </div>
                                <h4 class="card-title">Onyekachukwu Oguejiofor</h4>
                                <h6 class="text-muted mb-3">E-Commerce Specialist</h6>
                                <p class="card-text">Implemented the shopping cart and checkout functionality, including payment processing integration.</p>
                                <p class="text-muted small">Student ID: 8944787</p>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Team Member 4 -->
                    <div class="col">
                        <div class="card team-card h-100 border-0 shadow-sm">
                            <div class="card-body text-center p-4">
                                <div class="team-img mx-auto mb-3">
                                    <i class="bi bi-person-circle display-4 text-primary"></i>
                                </div>
                                <h4 class="card-title">Siva Rama Krishna Digumarthy</h4>
                                <h6 class="text-muted mb-3">Database Architect</h6>
                                <p class="card-text">Designed and implemented the database structure and optimized queries for maximum performance.</p>
                                <p class="text-muted small">Student ID: 8990106</p>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Team Member 5 -->
                    <div class="col">
                        <div class="card team-card h-100 border-0 shadow-sm">
                            <div class="card-body text-center p-4">
                                <div class="team-img mx-auto mb-3">
                                    <i class="bi bi-person-circle display-4 text-primary"></i>
                                </div>
                                <h4 class="card-title">Varshith Reddy Remidi</h4>
                                <h6 class="text-muted mb-3">Full Stack Developer</h6>
                                <p class="card-text">Developed the admin panel and integrated all system components for seamless operation.</p>
                                <p class="text-muted small">Student ID: 8992928</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Development Process Section -->
        <div class="row">
            <div class="col-lg-8 mx-auto">
                <div class="card border-0 shadow-sm">
                    <div class="card-body p-4">
                        <h3 class="text-center mb-4">Our Development Process</h3>
                        <div class="timeline">
                            <div class="timeline-item">
                                <div class="timeline-icon bg-primary text-white">
                                    <i class="bi bi-lightbulb"></i>
                                </div>
                                <div class="timeline-content">
                                    <h5>Conceptualization</h5>
                                    <p>Brainstormed the e-commerce concept and defined project scope and requirements.</p>
                                </div>
                            </div>
                            <div class="timeline-item">
                                <div class="timeline-icon bg-primary text-white">
                                    <i class="bi bi-layout-text-window-reverse"></i>
                                </div>
                                <div class="timeline-content">
                                    <h5>Wireframing & Design</h5>
                                    <p>Created detailed wireframes and UI designs for all pages and components.</p>
                                </div>
                            </div>
                            <div class="timeline-item">
                                <div class="timeline-icon bg-primary text-white">
                                    <i class="bi bi-code-square"></i>
                                </div>
                                <div class="timeline-content">
                                    <h5>Development</h5>
                                    <p>Implemented frontend and backend functionality using ASP.NET and Bootstrap.</p>
                                </div>
                            </div>
                            <div class="timeline-item">
                                <div class="timeline-icon bg-primary text-white">
                                    <i class="bi bi-database"></i>
                                </div>
                                <div class="timeline-content">
                                    <h5>Database Integration</h5>
                                    <p>Designed and implemented the SQL database structure and integration.</p>
                                </div>
                            </div>
                            <div class="timeline-item">
                                <div class="timeline-icon bg-primary text-white">
                                    <i class="bi bi-check-circle"></i>
                                </div>
                                <div class="timeline-content">
                                    <h5>Testing & Deployment</h5>
                                    <p>Conducted thorough testing and deployed the final application.</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <style>
        .team-card {
            transition: all 0.3s ease;
            border-radius: 12px;
        }
        
        .team-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 20px rgba(0, 0, 0, 0.1);
        }
        
        .team-img {
            width: 100px;
            height: 100px;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: rgba(108, 92, 231, 0.1);
            border-radius: 50%;
        }
        
        .timeline {
            position: relative;
            padding-left: 50px;
        }
        
        .timeline-item {
            position: relative;
            margin-bottom: 30px;
        }
        
        .timeline-icon {
            position: absolute;
            left: -50px;
            top: 0;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .timeline-content {
            padding: 20px;
            background: #f8f9fa;
            border-radius: 8px;
        }
        
        .timeline-content h5 {
            color: var(--primary-color);
            margin-bottom: 10px;
        }
        
        @media (max-width: 768px) {
            .timeline {
                padding-left: 30px;
            }
            
            .timeline-icon {
                left: -30px;
                width: 30px;
                height: 30px;
                font-size: 0.8rem;
            }
        }
    </style>
</asp:Content>