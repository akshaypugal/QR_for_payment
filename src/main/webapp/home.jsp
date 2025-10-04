<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Attendance | Dashboard</title>

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Source+Sans+Pro:300,400,400i,700&display=fallback">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- Ionicons -->
  <link rel="stylesheet" href="https://code.ionicframework.com/ionicons/2.0.1/css/ionicons.min.css">
  <!-- Tempusdominus Bootstrap 4 -->
  <link rel="stylesheet" href="plugins/tempusdominus-bootstrap-4/css/tempusdominus-bootstrap-4.min.css">
  <!-- iCheck -->
  <link rel="stylesheet" href="plugins/icheck-bootstrap/icheck-bootstrap.min.css">
  <!-- JQVMap -->
  <link rel="stylesheet" href="plugins/jqvmap/jqvmap.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
  <!-- overlayScrollbars -->
  <link rel="stylesheet" href="plugins/overlayScrollbars/css/OverlayScrollbars.min.css">
  <!-- Daterange picker -->
  <link rel="stylesheet" href="plugins/daterangepicker/daterangepicker.css">
  <!-- summernote -->
  <link rel="stylesheet" href="plugins/summernote/summernote-bs4.min.css">
</head>
<body class="hold-transition sidebar-mini layout-fixed">
<div class="wrapper">

  <!-- Content Wrapper -->
  <div class="content-wrapper">
    <section class="content">
      <div class="container-fluid">

        <div class="row">
          <!-- Left Card: Profile + Punch -->
          <div class="col-xl-3 col-lg-4">
            <div class="card card-primary card-outline">
              <div class="card-body text-center">
                <h6 class="text-muted mb-2">
                  <c:out value="${greeting}"/>, <c:out value="${username}"/>
                </h6>
                <h4><c:out value="${currentTime}"/></h4>

                <div class="mt-3 mb-3">
                  <img src="${profile}" alt="Profile" class="img-circle elevation-2" style="width:100px;height:100px;">
                </div>

                <span class="badge badge-primary mb-3">
                  Production: <c:out value="${production}"/> hrs
                </span>

                <p class="mb-2">
                  <i class="fas fa-fingerprint text-primary"></i>
                  Punch In at <c:out value="${punch_in}"/>
                </p>

                <form action="attendanceServlet" method="post">
                  <input type="hidden" name="nextAction" value="${nextAction}">
                  <button type="submit" class="btn btn-dark btn-block">
                    <c:out value="${nextAction}"/>
                  </button>
                </form>
              </div>
            </div>
          </div>

          <!-- Right Side: Stats -->
          <div class="col-xl-9 col-lg-8">
            <div class="row">

              <!-- Total Hours Today -->
              <div class="col-md-4">
                <div class="small-box bg-info">
                  <div class="inner">
                    <h3>8.36 / 9</h3>
                    <p>Total Hours Today</p>
                  </div>
                  <div class="icon">
                    <i class="fas fa-clock"></i>
                  </div>
                </div>
              </div>

              <!-- Total Hours Week -->
              <div class="col-md-4">
                <div class="small-box bg-success">
                  <div class="inner">
                    <h3>10 / 40</h3>
                    <p>Total Hours Week</p>
                  </div>
                  <div class="icon">
                    <i class="fas fa-calendar-week"></i>
                  </div>
                </div>
              </div>

              <!-- Total Hours Month -->
              <div class="col-md-4">
                <div class="small-box bg-warning">
                  <div class="inner">
                    <h3>75 / 98</h3>
                    <p>Total Hours Month</p>
                  </div>
                  <div class="icon">
                    <i class="fas fa-calendar-alt"></i>
                  </div>
                </div>
              </div>
            </div>

            <!-- Detailed Breakdown -->
            <div class="card">
              <div class="card-header">
                <h3 class="card-title">Work Summary</h3>
              </div>
              <div class="card-body">
                <div class="row text-center">
                  <div class="col-sm-3">
                    <p>Total Working Hours</p>
                    <h4>12h 36m</h4>
                  </div>
                  <div class="col-sm-3">
                    <p>Productive Hours</p>
                    <h4>08h 36m</h4>
                  </div>
                  <div class="col-sm-3">
                    <p>Break Hours</p>
                    <h4>22m 15s</h4>
                  </div>
                  <div class="col-sm-3">
                    <p>Overtime</p>
                    <h4>02h 15m</h4>
                  </div>
                </div>

                <!-- Progress Timeline -->
                <div class="progress mt-4" style="height: 24px;">
                  <div class="progress-bar bg-primary" style="width: 18%"></div>
                  <div class="progress-bar bg-success" style="width: 18%"></div>
                  <div class="progress-bar bg-warning" style="width: 5%"></div>
                  <div class="progress-bar bg-success" style="width: 28%"></div>
                  <div class="progress-bar bg-warning" style="width: 17%"></div>
                  <div class="progress-bar bg-success" style="width: 22%"></div>
                  <div class="progress-bar bg-warning" style="width: 5%"></div>
                  <div class="progress-bar bg-info" style="width: 3%"></div>
                  <div class="progress-bar bg-info" style="width: 2%"></div>
                  <div class="progress-bar bg-light" style="width: 18%"></div>
                </div>

                <div class="d-flex justify-content-between mt-2 flex-wrap">
                  <span class="text-xs">06:00</span>
                  <span class="text-xs">07:00</span>
                  <span class="text-xs">08:00</span>
                  <span class="text-xs">09:00</span>
                  <span class="text-xs">10:00</span>
                  <span class="text-xs">11:00</span>
                  <span class="text-xs">12:00</span>
                  <span class="text-xs">13:00</span>
                  <span class="text-xs">14:00</span>
                  <span class="text-xs">15:00</span>
                  <span class="text-xs">16:00</span>
                  <span class="text-xs">17:00</span>
                  <span class="text-xs">18:00</span>
                  <span class="text-xs">19:00</span>
                  <span class="text-xs">20:00</span>
                  <span class="text-xs">21:00</span>
                  <span class="text-xs">22:00</span>
                  <span class="text-xs">23:00</span>
                </div>
              </div>
            </div>
          </div>
        </div> <!-- /.row -->

      </div><!-- /.container-fluid -->
    </section>
  </div>
  <!-- /.content-wrapper -->

  <%-- <jsp:include page="../../../footer.jsp"></jsp:include> --%>
</div>
<!-- ./wrapper -->

<!-- jQuery -->
<script src="plugins/jquery/jquery.min.js"></script>
<!-- jQuery UI 1.11.4 -->
<script src="plugins/jquery-ui/jquery-ui.min.js"></script>
<script>
  $.widget.bridge('uibutton', $.ui.button)
</script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- ChartJS -->
<script src="plugins/chart.js/Chart.min.js"></script>
<!-- Sparkline -->
<script src="plugins/sparklines/sparkline.js"></script>
<!-- JQVMap -->
<script src="plugins/jqvmap/jquery.vmap.min.js"></script>
<script src="plugins/jqvmap/maps/jquery.vmap.usa.js"></script>
<!-- jQuery Knob Chart -->
<script src="plugins/jquery-knob/jquery.knob.min.js"></script>
<!-- daterangepicker -->
<script src="plugins/moment/moment.min.js"></script>
<script src="plugins/daterangepicker/daterangepicker.js"></script>
<!-- Tempusdominus Bootstrap 4 -->
<script src="plugins/tempusdominus-bootstrap-4/js/tempusdominus-bootstrap-4.min.js"></script>
<!-- Summernote -->
<script src="plugins/summernote/summernote-bs4.min.js"></script>
<!-- overlayScrollbars -->
<script src="plugins/overlayScrollbars/js/jquery.overlayScrollbars.min.js"></script>
<!-- AdminLTE App -->
<script src="dist/js/adminlte.js"></script>
<!-- AdminLTE demo -->
<script src="dist/js/demo.js"></script>
<!-- AdminLTE dashboard -->
<script src="dist/js/pages/dashboard.js"></script>
</body>
</html>
