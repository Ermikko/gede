<?php
session_start();
error_reporting(0);
include('includes/config.php');
if (strlen($_SESSION['alogin']) == 0) {
    header('location:index.php');
} else {

    if (isset($_POST['submit'])) {
        $vehicletitle = $_POST['vehicletitle'];
        $brand = $_POST['brandname'];
        $vehicleoverview = $_POST['vehicalorcview'];
        $priceperday = $_POST['priceperday'];
        $fueltype = $_POST['fueltype'];
        $modelyear = $_POST['modelyear'];
        $seatingcapacity = $_POST['seatingcapacity'];
        $manual = $_POST['manual'];
        $otomatis = $_POST['otomatis'];
        $remdepancakram = $_POST['remdepancakram'];
        $remdepantromol = $_POST['remdepantromol'];
        $rembelakangcakram = $_POST['rembelakangcakram'];
        $rembelakangtromol = $_POST['rembelakangtromol'];
        $sohc = $_POST['sohc'];
        $injection = $_POST['injection'];
        $elektrikstarter = $_POST['elektrikstarter'];
        $tubeless = $_POST['tubeless'];
        $id = intval($_GET['id']);

        $sql = "update tblvehicles set VehiclesTitle=:vehicletitle,VehiclesBrand=:brand,VehiclesOverview=:vehicleoverview,PricePerDay=:priceperday,FuelType=:fueltype,ModelYear=:modelyear,SeatingCapacity=:seatingcapacity,AirConditioner=:airconditioner,PowerDoorLocks=:powerdoorlocks,AntiLockBrakingSystem=:antilockbrakingsys,BrakeAssist=:brakeassist,PowerSteering=:powersteering,DriverAirbag=:driverairbag,PassengerAirbag=:passengerairbag,PowerWindows=:powerwindow,CDPlayer=:cdplayer,CentralLocking=:centrallocking,CrashSensor=:crashcensor,LeatherSeats=:leatherseats where id=:id ";
        $query = $dbh->prepare($sql);
        $query->bindParam(':vehicletitle', $vehicletitle, PDO::PARAM_STR);
        $query->bindParam(':brand', $brand, PDO::PARAM_STR);
        $query->bindParam(':vehicleoverview', $vehicleoverview, PDO::PARAM_STR);
        $query->bindParam(':priceperday', $priceperday, PDO::PARAM_STR);
        $query->bindParam(':fueltype', $fueltype, PDO::PARAM_STR);
        $query->bindParam(':modelyear', $modelyear, PDO::PARAM_STR);
        $query->bindParam(':seatingcapacity', $seatingcapacity, PDO::PARAM_STR);
        $query->bindParam(':manual', $manual, PDO::PARAM_STR);
        $query->bindParam(':otomatis', $otomatis, PDO::PARAM_STR);
        $query->bindParam(':remdepancakram', $remdepancakram, PDO::PARAM_STR);
        $query->bindParam(':remdepantromol', $remdepantromol, PDO::PARAM_STR);
        $query->bindParam(':rembelakangcakram', $rembelakangcakram, PDO::PARAM_STR);
        $query->bindParam(':rembelakangtromol', $rembelakangtromol, PDO::PARAM_STR);
        $query->bindParam(':sohc', $sohc, PDO::PARAM_STR);
        $query->bindParam(':injection', $injection, PDO::PARAM_STR);
        $query->bindParam(':elektrikstarter', $elektrikstarter, PDO::PARAM_STR);
        $query->bindParam(':tubeless', $tubeless, PDO::PARAM_STR);
        $query->bindParam(':id', $id, PDO::PARAM_STR);
        $query->execute();

        $msg = "Data updated successfully";
    }


?>
    <!doctype html>
    <html lang="en" class="no-js">

    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
        <meta name="description" content="">
        <meta name="author" content="">
        <meta name="theme-color" content="#3e454c">

        <title>Motor Rental | Admin Edit Vehicle Info</title>

        <!-- Font awesome -->
        <link rel="stylesheet" href="css/font-awesome.min.css">
        <!-- Sandstone Bootstrap CSS -->
        <link rel="stylesheet" href="css/bootstrap.min.css">
        <!-- Bootstrap Datatables -->
        <link rel="stylesheet" href="css/dataTables.bootstrap.min.css">
        <!-- Bootstrap social button library -->
        <link rel="stylesheet" href="css/bootstrap-social.css">
        <!-- Bootstrap select -->
        <link rel="stylesheet" href="css/bootstrap-select.css">
        <!-- Bootstrap file input -->
        <link rel="stylesheet" href="css/fileinput.min.css">
        <!-- Awesome Bootstrap checkbox -->
        <link rel="stylesheet" href="css/awesome-bootstrap-checkbox.css">
        <!-- Admin Stye -->
        <link rel="stylesheet" href="css/style.css">
        <style>
            .errorWrap {
                padding: 10px;
                margin: 0 0 20px 0;
                background: #fff;
                border-left: 4px solid #dd3d36;
                -webkit-box-shadow: 0 1px 1px 0 rgba(0, 0, 0, .1);
                box-shadow: 0 1px 1px 0 rgba(0, 0, 0, .1);
            }

            .succWrap {
                padding: 10px;
                margin: 0 0 20px 0;
                background: #fff;
                border-left: 4px solid #5cb85c;
                -webkit-box-shadow: 0 1px 1px 0 rgba(0, 0, 0, .1);
                box-shadow: 0 1px 1px 0 rgba(0, 0, 0, .1);
            }
        </style>
    </head>

    <body>
        <?php include('includes/header.php'); ?>
        <div class="ts-main-content">
            <?php include('includes/leftbar.php'); ?>
            <div class="content-wrapper">
                <div class="container-fluid">

                    <div class="row">
                        <div class="col-md-12">

                            <h2 class="page-title">Edit Vehicle</h2>

                            <div class="row">
                                <div class="col-md-12">
                                    <div class="panel panel-default">
                                        <div class="panel-heading">Basic Info</div>
                                        <div class="panel-body">
                                            <?php if ($msg) { ?><div class="succWrap"><strong>SUCCESS</strong>:<?php echo htmlentities($msg); ?> </div><?php } ?>
                                            <?php
                                            $id = intval($_GET['id']);
                                            $sql = "SELECT tblvehicles.*,tblbrands.BrandName,tblbrands.id as bid from tblvehicles join tblbrands on tblbrands.id=tblvehicles.VehiclesBrand where tblvehicles.id=:id";
                                            $query = $dbh->prepare($sql);
                                            $query->bindParam(':id', $id, PDO::PARAM_STR);
                                            $query->execute();
                                            $results = $query->fetchAll(PDO::FETCH_OBJ);
                                            $cnt = 1;
                                            if ($query->rowCount() > 0) {
                                                foreach ($results as $result) {    ?>

                                                    <form method="post" class="form-horizontal" enctype="multipart/form-data">
                                                        <div class="form-group">
                                                            <label class="col-sm-2 control-label">Vehicle Title<span style="color:red">*</span></label>
                                                            <div class="col-sm-4">
                                                                <input type="text" name="vehicletitle" class="form-control" value="<?php echo htmlentities($result->VehiclesTitle) ?>" required>
                                                            </div>
                                                            <label class="col-sm-2 control-label">Select Brand<span style="color:red">*</span></label>
                                                            <div class="col-sm-4">
                                                                <select class="selectpicker" name="brandname" required>
                                                                    <option value="<?php echo htmlentities($result->bid); ?>"><?php echo htmlentities($bdname = $result->BrandName); ?> </option>
                                                                    <?php $ret = "select id,BrandName from tblbrands";
                                                                    $query = $dbh->prepare($ret);
                                                                    //$query->bindParam(':id',$id, PDO::PARAM_STR);
                                                                    $query->execute();
                                                                    $resultss = $query->fetchAll(PDO::FETCH_OBJ);
                                                                    if ($query->rowCount() > 0) {
                                                                        foreach ($resultss as $results) {
                                                                            if ($results->BrandName == $bdname) {
                                                                                continue;
                                                                            } else {
                                                                    ?>
                                                                                <option value="<?php echo htmlentities($results->id); ?>"><?php echo htmlentities($results->BrandName); ?></option>
                                                                    <?php }
                                                                        }
                                                                    } ?>

                                                                </select>
                                                            </div>
                                                        </div>

                                                        <div class="hr-dashed"></div>
                                                        <div class="form-group">
                                                            <label class="col-sm-2 control-label">Vehical Overview<span style="color:red">*</span></label>
                                                            <div class="col-sm-10">
                                                                <textarea class="form-control" name="vehicalorcview" rows="3" required><?php echo htmlentities($result->VehiclesOverview); ?></textarea>
                                                            </div>
                                                        </div>

                                                        <div class="form-group">
                                                            <label class="col-sm-2 control-label">Price Per Day(in Rupiah)<span style="color:red">*</span></label>
                                                            <div class="col-sm-4">
                                                                <input type="text" name="priceperday" class="form-control" value="<?php echo htmlentities($result->PricePerDay); ?>" required>
                                                            </div>
                                                            <label class="col-sm-2 control-label">Select Fuel Type<span style="color:red">*</span></label>
                                                            <div class="col-sm-4">
                                                                <select class="selectpicker" name="fueltype" required>
                                                                    <option value="<?php echo htmlentities($result->FuelType); ?>"> <?php echo htmlentities($result->FuelType); ?> </option>

                                                                    <option value="Petrol">Premium</option>
                                                                    <option value="Diesel">Pertalite</option>
                                                                    <option value="CNG">Pertamax</option>
                                                                </select>
                                                            </div>
                                                        </div>


                                                        <div class="form-group">
                                                            <label class="col-sm-2 control-label">Model Year<span style="color:red">*</span></label>
                                                            <div class="col-sm-4">
                                                                <input type="text" name="modelyear" class="form-control" value="<?php echo htmlentities($result->ModelYear); ?>" required>
                                                            </div>
                                                            <label class="col-sm-2 control-label">Seating Capacity<span style="color:red">*</span></label>
                                                            <div class="col-sm-4">
                                                                <input type="text" name="seatingcapacity" class="form-control" value="<?php echo htmlentities($result->SeatingCapacity); ?>" required>
                                                            </div>
                                                        </div>
                                                        <div class="hr-dashed"></div>
                                                        <div class="form-group">
                                                            <div class="col-sm-12">
                                                                <h4><b>Vehicle Images</b></h4>
                                                            </div>
                                                        </div>


                                                        <div class="form-group">
                                                            <div class="col-sm-4">
                                                                Image 1 <img src="img/vehicleimages/<?php echo htmlentities($result->Vimage1); ?>" width="300" height="200" style="border:solid 1px #000">
                                                                <a href="changeimage1.php?imgid=<?php echo htmlentities($result->id) ?>">Change Image 1</a>
                                                            </div>
                                                            <div class="col-sm-4">
                                                                Image 2<img src="img/vehicleimages/<?php echo htmlentities($result->Vimage2); ?>" width="300" height="200" style="border:solid 1px #000">
                                                                <a href="changeimage2.php?imgid=<?php echo htmlentities($result->id) ?>">Change Image 2</a>
                                                            </div>
                                                            <div class="col-sm-4">
                                                                Image 3<img src="img/vehicleimages/<?php echo htmlentities($result->Vimage3); ?>" width="300" height="200" style="border:solid 1px #000">
                                                                <a href="changeimage3.php?imgid=<?php echo htmlentities($result->id) ?>">Change Image 3</a>
                                                            </div>
                                                        </div>


                                                        <div class="form-group">
                                                            <div class="col-sm-4">
                                                                Image 4<img src="img/vehicleimages/<?php echo htmlentities($result->Vimage4); ?>" width="300" height="200" style="border:solid 1px #000">
                                                                <a href="changeimage4.php?imgid=<?php echo htmlentities($result->id) ?>">Change Image 4</a>
                                                            </div>
                                                            <div class="col-sm-4">
                                                                Image 5
                                                                <?php if ($result->Vimage5 == "") {
                                                                    echo htmlentities("File not available");
                                                                } else { ?>
                                                                    <img src="img/vehicleimages/<?php echo htmlentities($result->Vimage5); ?>" width="300" height="200" style="border:solid 1px #000">
                                                                    <a href="changeimage5.php?imgid=<?php echo htmlentities($result->id) ?>">Change Image 5</a>
                                                                <?php } ?>
                                                            </div>

                                                        </div>
                                                        <div class="hr-dashed"></div>
                                        </div>
                                    </div>
                                </div>
                            </div>



                            <div class="row">
                                <div class="col-md-12">
                                    <div class="panel panel-default">
                                        <div class="panel-heading">Accessories</div>
                                        <div class="panel-body">


                                            <div class="form-group">
                                                <div class="col-sm-3">
                                                    <?php if ($result->Manual == 1) { ?>
                                                        <div class="checkbox checkbox-inline">
                                                            <input type="checkbox" id="inlineCheckbox1" name="manual" checked value="1">
                                                            <label for="inlineCheckbox1"> Manual </label>
                                                        </div>
                                                    <?php } else { ?>
                                                        <div class="checkbox checkbox-inline">
                                                            <input type="checkbox" id="inlineCheckbox1" name="manual" value="1">
                                                            <label for="inlineCheckbox1"> Manual </label>
                                                        </div>
                                                    <?php } ?>
                                                </div>
                                                <div class="col-sm-3">
                                                    <?php if ($result->Otomatis == 1) { ?>
                                                        <div class="checkbox checkbox-inline">
                                                            <input type="checkbox" id="inlineCheckbox1" name="otomatis" checked value="1">
                                                            <label for="inlineCheckbox2"> Otomatis </label>
                                                        </div>
                                                    <?php } else { ?>
                                                        <div class="checkbox checkbox-success checkbox-inline">
                                                            <input type="checkbox" id="inlineCheckbox1" name="otomatis" value="1">
                                                            <label for="inlineCheckbox2"> Otomatis </label>
                                                        </div>
                                                    <?php } ?>
                                                </div>
                                                <div class="col-sm-3">
                                                    <?php if ($result->RemDepanCakram == 1) { ?>
                                                        <div class="checkbox checkbox-inline">
                                                            <input type="checkbox" id="inlineCheckbox1" name="remdepancakram" checked value="1">
                                                            <label for="inlineCheckbox3"> Rem Depan Cakram </label>
                                                        </div>
                                                    <?php } else { ?>
                                                        <div class="checkbox checkbox-inline">
                                                            <input type="checkbox" id="inlineCheckbox1" name="remdepancakram" value="1">
                                                            <label for="inlineCheckbox3"> Rem Depan Cakram </label>
                                                        </div>
                                                    <?php } ?>
                                                </div>
                                                <div class="col-sm-3">
                                                    <?php if ($result->RemDepanTromol == 1) {
                                                    ?>
                                                        <div class="checkbox checkbox-inline">
                                                            <input type="checkbox" id="inlineCheckbox1" name="remdepantromol" checked value="1">
                                                            <label for="inlineCheckbox3"> Rem Depan Tromol </label>
                                                        </div>
                                                    <?php } else { ?>
                                                        <div class="checkbox checkbox-inline">
                                                            <input type="checkbox" id="inlineCheckbox1" name="remdepantromol" value="1">
                                                            <label for="inlineCheckbox3"> Rem Depan Tromol </label>
                                                        </div>
                                                    <?php } ?>
                                                </div>

                                                <div class="form-group">
                                                    <?php if ($result->RemBelakangCakram == 1) {
                                                    ?>
                                                        <div class="col-sm-3">
                                                            <div class="checkbox checkbox-inline">
                                                                <input type="checkbox" id="inlineCheckbox1" name="rembelakangcakram" checked value="1">
                                                                <label for="inlineCheckbox1"> Rem Belakang Cakram </label>
                                                            </div>
                                                        <?php } else { ?>
                                                            <div class="col-sm-3">
                                                                <div class="checkbox checkbox-inline">
                                                                    <input type="checkbox" id="inlineCheckbox1" name="rembelakangcakram" value="1">
                                                                    <label for="inlineCheckbox1"> Rem Belakang Cakram </label>
                                                                </div>
                                                            <?php } ?>
                                                            </div>
                                                            <div class="col-sm-3">
                                                                <?php if ($result->RemBelakangTromol == 1) {
                                                                ?>
                                                                    <div class="checkbox checkbox-inline">
                                                                        <input type="checkbox" id="inlineCheckbox1" name="rembelakangtromol" checked value="1">
                                                                        <label for="inlineCheckbox2">Rem Belakang Tromol</label>
                                                                    </div>
                                                                <?php } else { ?>
                                                                    <div class="checkbox checkbox-inline">
                                                                        <input type="checkbox" id="inlineCheckbox1" name="rembelakangtromol" value="1">
                                                                        <label for="inlineCheckbox2">Rem Belakang Tromol</label>
                                                                    <?php } ?>
                                                                    </div>
                                                                    <div class="col-sm-3">
                                                                        <?php if ($result->SOHC == 1) {
                                                                        ?>
                                                                            <div class="checkbox checkbox-inline">
                                                                                <input type="checkbox" id="inlineCheckbox1" name="sohc" checked value="1">
                                                                                <label for="inlineCheckbox3"> SOHC </label>
                                                                            </div>
                                                                        <?php } else { ?>
                                                                            <div class="checkbox checkbox-inline">
                                                                                <input type="checkbox" id="inlineCheckbox1" name="sohc" value="1">
                                                                                <label for="inlineCheckbox3"> SOHC </label>
                                                                            </div>
                                                                        <?php } ?>
                                                                    </div>
                                                                    <div class="col-sm-3">
                                                                        <?php if ($result->Injection == 1) {
                                                                        ?>
                                                                            <div class="checkbox checkbox-inline">
                                                                                <input type="checkbox" id="inlineCheckbox1" name="injection" checked value="1">
                                                                                <label for="inlineCheckbox3"> Injection </label>
                                                                            </div>
                                                                        <?php } else { ?>
                                                                            <div class="checkbox checkbox-inline">
                                                                                <input type="checkbox" id="inlineCheckbox1" name="injection" value="1">
                                                                                <label for="inlineCheckbox3"> Injection </label>
                                                                            </div>
                                                                        <?php } ?>
                                                                    </div>


                                                                    <div class="form-group">
                                                                        <div class="col-sm-3">
                                                                            <?php if ($result->ElektrikStarter == 1) {
                                                                            ?>
                                                                                <div class="checkbox checkbox-inline">
                                                                                    <input type="checkbox" id="inlineCheckbox1" name="elektrikstarter" checked value="1">
                                                                                    <label for="inlineCheckbox1"> CD Player </label>
                                                                                </div>
                                                                            <?php } else { ?>
                                                                                <div class="checkbox checkbox-inline">
                                                                                    <input type="checkbox" id="inlineCheckbox1" name="elektrikstarter" value="1">
                                                                                    <label for="inlineCheckbox1"> Elektrik Starter </label>
                                                                                </div>
                                                                            <?php } ?>
                                                                        </div>
                                                                        <div class="col-sm-3">
                                                                            <?php if ($result->Tubeless == 1) {
                                                                            ?>
                                                                                <div class="checkbox  checkbox-inline">
                                                                                    <input type="checkbox" id="inlineCheckbox1" name="tubeless" checked value="1">
                                                                                    <label for="inlineCheckbox2">Tubeless</label>
                                                                                </div>
                                                                            <?php } else { ?>
                                                                                <div class="checkbox checkbox-success checkbox-inline">
                                                                                    <input type="checkbox" id="inlineCheckbox1" name="tubeless" value="1">
                                                                                    <label for="inlineCheckbox2">Tubeless</label>
                                                                                </div>
                                                                            <?php } ?>
                                                                        </div>

                                                                    </div>

                                                            <?php }
                                                    } ?>


                                                            <div class="form-group">
                                                                <div class="col-sm-8 col-sm-offset-2">

                                                                    <button class="btn btn-primary" name="submit" type="submit" style="margin-top:4%">Save changes</button>
                                                                </div>
                                                            </div>

                                                            </form>
                                                            </div>
                                                        </div>
                                                </div>
                                            </div>



                                        </div>
                                    </div>



                                </div>
                            </div>
                        </div>

                        <!-- Loading Scripts -->
                        <script src="js/jquery.min.js"></script>
                        <script src="js/bootstrap-select.min.js"></script>
                        <script src="js/bootstrap.min.js"></script>
                        <script src="js/jquery.dataTables.min.js"></script>
                        <script src="js/dataTables.bootstrap.min.js"></script>
                        <script src="js/Chart.min.js"></script>
                        <script src="js/fileinput.js"></script>
                        <script src="js/chartData.js"></script>
                        <script src="js/main.js"></script>
    </body>

    </html>
<?php } ?>