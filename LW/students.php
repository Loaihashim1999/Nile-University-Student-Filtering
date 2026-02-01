<?php
// 1. إعدادات الاتصال بقاعدة البيانات (عدل البيانات حسب جهازك)
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "nile_university_db"; // اسم قاعدة البيانات الخاصة بك

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die("فشل الاتصال: " . $conn->connect_error);
}


$selected_dept = isset($_GET['department']) ? $_GET['department'] : '';

if ($selected_dept != "") {
    // جلب الطلاب بناءً على القسم المختار
    $stmt = $conn->prepare("SELECT * FROM students WHERE Department = ?");
    $stmt->bind_param("s", $selected_dept);
    $stmt->execute();
    $result = $stmt->get_result();
} else {
    // جلب جميع الطلاب
    $sql = "SELECT * FROM students";
    $result = $conn->query($sql);
}

// 3. جلب قائمة الأقسام الفريدة لعرضها في القائمة المنسدلة
$dept_sql = "SELECT DISTINCT Department FROM students";
$dept_result = $conn->query($dept_sql);
?>

<!DOCTYPE html>
<html lang="ar" dir="ltr">
<head>
    <meta charset="UTF-8">
    <title>All Students List</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        h2 { color: #333; }
        .filter-section { margin-bottom: 20px; background: #f4f4f4; padding: 15px; border-radius: 5px; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        table, th, td { border: 1px solid #ccc; }
        th, td { padding: 10px; text-align: left; }
        th { background-color: #f2f2f2; }
        tr:nth-child(even) { background-color: #fafafa; }
        select { padding: 5px; border-radius: 4px; width: 200px; }
    </style>
</head>
<body>

    <h2>All Students</h2>

    <div class="filter-section">
        <form method="GET" action="">
            <label for="department">Filter by Department: </label>
            <select name="department" id="department" onchange="this.form.submit()">
                <option value="">-- All Departments --</option>
                <?php
                if ($dept_result->num_rows > 0) {
                    while($dept_row = $dept_result->fetch_assoc()) {
                        $dept_name = $dept_row['Department'];
                        $selected = ($selected_dept == $dept_name) ? "selected" : "";
                        echo "<option value='$dept_name' $selected>$dept_name</option>";
                    }
                }
                ?>
            </select>
        </form>
    </div>

    <table>
        <thead>
            <tr>
                <th>Student Number</th>
                <th>Full Name</th>
                <th>Email</th>
                <th>Department</th>
            </tr>
        </thead>
        <tbody>
            <?php
            if ($result->num_rows > 0) {
                while($row = $result->fetch_assoc()) {
                    echo "<tr>";
                    echo "<td>" . $row["StudentNumber"] . "</td>";
                    echo "<td>" . $row["FullName"] . "</td>";
                    echo "<td>" . $row["Email"] . "</td>";
                    echo "<td>" . $row["Department"] . "</td>";
                    echo "</tr>";
                }
            } else {
                echo "<tr><td colspan='4' style='text-align:center;'>No students found</td></tr>";
            }
            ?>
        </tbody>
    </table>

    <p>Total Students: <?php echo $result->num_rows; ?></p>

</body>
</html>

<?php $conn->close(); ?>