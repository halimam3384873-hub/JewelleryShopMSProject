using System.Windows.Forms;

namespace JewelleryShopMS
{
    partial class ReportsForm
    {
        private System.ComponentModel.IContainer components = null;

        private Label label1;
        private Button btnSalesReport;
        private DataGridView dgvReports;
        private Button btnCustomerHistory;
        private Button btnStockReport;
        private Button btnBack;

        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }

            base.Dispose(disposing);
        }

        private void InitializeComponent()
        {
            this.label1 = new System.Windows.Forms.Label();
            this.btnSalesReport = new System.Windows.Forms.Button();
            this.dgvReports = new System.Windows.Forms.DataGridView();
            this.btnCustomerHistory = new System.Windows.Forms.Button();
            this.btnStockReport = new System.Windows.Forms.Button();
            this.btnBack = new System.Windows.Forms.Button();
            ((System.ComponentModel.ISupportInitialize)(this.dgvReports)).BeginInit();
            this.SuspendLayout();
            // 
            // label1
            // 
            this.label1.AutoSize = true;
            this.label1.Font = new System.Drawing.Font("Times New Roman", 22F, System.Drawing.FontStyle.Bold);
            this.label1.ForeColor = System.Drawing.Color.DarkMagenta;
            this.label1.Location = new System.Drawing.Point(120, 20);
            this.label1.Name = "label1";
            this.label1.Size = new System.Drawing.Size(705, 51);
            this.label1.TabIndex = 0;
            this.label1.Text = "Jewellery Shop Management System";
            // 
            // btnSalesReport
            // 
            this.btnSalesReport.BackColor = System.Drawing.Color.LavenderBlush;
            this.btnSalesReport.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnSalesReport.Font = new System.Drawing.Font("Microsoft Sans Serif", 11F);
            this.btnSalesReport.ForeColor = System.Drawing.Color.DarkMagenta;
            this.btnSalesReport.Location = new System.Drawing.Point(80, 100);
            this.btnSalesReport.Name = "btnSalesReport";
            this.btnSalesReport.Size = new System.Drawing.Size(180, 45);
            this.btnSalesReport.TabIndex = 1;
            this.btnSalesReport.Text = "Sales Report";
            this.btnSalesReport.UseVisualStyleBackColor = false;
            // 
            // dgvReports
            // 
            this.dgvReports.BackgroundColor = System.Drawing.Color.White;
            this.dgvReports.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgvReports.Location = new System.Drawing.Point(80, 180);
            this.dgvReports.Name = "dgvReports";
            this.dgvReports.RowHeadersWidth = 51;
            this.dgvReports.RowTemplate.Height = 24;
            this.dgvReports.Size = new System.Drawing.Size(620, 200);
            this.dgvReports.TabIndex = 5;
            // 
            // btnCustomerHistory
            // 
            this.btnCustomerHistory.BackColor = System.Drawing.Color.LavenderBlush;
            this.btnCustomerHistory.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnCustomerHistory.Font = new System.Drawing.Font("Microsoft Sans Serif", 11F);
            this.btnCustomerHistory.ForeColor = System.Drawing.Color.DarkMagenta;
            this.btnCustomerHistory.Location = new System.Drawing.Point(300, 100);
            this.btnCustomerHistory.Name = "btnCustomerHistory";
            this.btnCustomerHistory.Size = new System.Drawing.Size(180, 45);
            this.btnCustomerHistory.TabIndex = 2;
            this.btnCustomerHistory.Text = "Customer History";
            this.btnCustomerHistory.UseVisualStyleBackColor = false;
            // 
            // btnStockReport
            // 
            this.btnStockReport.BackColor = System.Drawing.Color.LavenderBlush;
            this.btnStockReport.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnStockReport.Font = new System.Drawing.Font("Microsoft Sans Serif", 11F);
            this.btnStockReport.ForeColor = System.Drawing.Color.DarkMagenta;
            this.btnStockReport.Location = new System.Drawing.Point(520, 100);
            this.btnStockReport.Name = "btnStockReport";
            this.btnStockReport.Size = new System.Drawing.Size(180, 45);
            this.btnStockReport.TabIndex = 3;
            this.btnStockReport.Text = "Stock Report";
            this.btnStockReport.UseVisualStyleBackColor = false;
            // 
            // btnBack
            // 
            this.btnBack.BackColor = System.Drawing.Color.LavenderBlush;
            this.btnBack.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnBack.Font = new System.Drawing.Font("Microsoft Sans Serif", 11F);
            this.btnBack.ForeColor = System.Drawing.Color.DarkMagenta;
            this.btnBack.Location = new System.Drawing.Point(300, 420);
            this.btnBack.Name = "btnBack";
            this.btnBack.Size = new System.Drawing.Size(180, 45);
            this.btnBack.TabIndex = 4;
            this.btnBack.Text = "Back";
            this.btnBack.UseVisualStyleBackColor = false;
            // 
            // ReportsForm
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(12F, 25F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.BackColor = System.Drawing.Color.Thistle;
            this.ClientSize = new System.Drawing.Size(951, 520);
            this.Controls.Add(this.label1);
            this.Controls.Add(this.btnSalesReport);
            this.Controls.Add(this.btnCustomerHistory);
            this.Controls.Add(this.btnStockReport);
            this.Controls.Add(this.btnBack);
            this.Controls.Add(this.dgvReports);
            this.Font = new System.Drawing.Font("Microsoft Sans Serif", 10F);
            this.Name = "ReportsForm";
            this.Text = "JewelleryShopManagementForm";
            ((System.ComponentModel.ISupportInitialize)(this.dgvReports)).EndInit();
            this.ResumeLayout(false);
            this.PerformLayout();

        }
    }
}