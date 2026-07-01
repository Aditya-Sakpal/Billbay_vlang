-- ===== bbz_items (used_by 13 reports) =====
CREATE TABLE `bbz_items` (
  `item_id` double DEFAULT NULL,
  `item_name` text,
  `category` text,
  `item_type` text,
  `weight` double DEFAULT NULL,
  `alc_vol` double DEFAULT NULL,
  `sale_ok` text,
  `purchase_ok` text,
  `date_created` text,
  `hs_code` double DEFAULT NULL,
  `active` text,
  `duty_paid_cost` double DEFAULT NULL,
  `duty_free_cost` double DEFAULT NULL,
  `item_label` text,
  `coo` text,
  `allocated` double DEFAULT NULL,
  `agency` double DEFAULT NULL,
  `fine_wine` double DEFAULT NULL,
  `odd_end` double DEFAULT NULL,
  `no_ro` double DEFAULT NULL,
  `list_price` double DEFAULT NULL,
  `landed_cost` double DEFAULT NULL,
  `po_price` double DEFAULT NULL,
  `df_cost` double DEFAULT NULL,
  `dp_cost` double DEFAULT NULL,
  `expiry_date` double DEFAULT NULL,
  `lp` double DEFAULT NULL,
  `rpc` text,
  `sap_main_cost` double DEFAULT NULL,
  `item_group` text,
  `vintage` text,
  `alcohol` double DEFAULT NULL,
  `volume` double DEFAULT NULL,
  `maturity` text,
  `wine_type` text,
  `region` text,
  `appellation` text,
  `LW315` double DEFAULT NULL,
  `MAIN` double DEFAULT NULL,
  `ONHAND` double DEFAULT NULL,
  `fcast_in` double DEFAULT NULL,
  `fcast_out` double DEFAULT NULL,
  `available` double DEFAULT NULL,
  `pack_size` text,
  `datestamp` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_pay (used_by 11 reports) =====
CREATE TABLE `bbz_pay` (
  `partner_id` double DEFAULT NULL,
  `customer` text,
  `credit_term` double DEFAULT NULL,
  `avg_pay_term` double DEFAULT NULL,
  `avg_sales` double DEFAULT NULL,
  `avg_pay_term_3` double DEFAULT NULL,
  `avg_sales_3` double DEFAULT NULL,
  `avg_pay_term_m1` double DEFAULT NULL,
  `avg_sales_m1` double DEFAULT NULL,
  `avg_pay_term_m2` double DEFAULT NULL,
  `avg_sales_m2` double DEFAULT NULL,
  `avg_pay_term_m3` double DEFAULT NULL,
  `avg_sales_m3` double DEFAULT NULL,
  `avg_pay_term_m4` double DEFAULT NULL,
  `avg_sales_m4` double DEFAULT NULL,
  `avg_pay_term_m5` double DEFAULT NULL,
  `avg_sales_m5` double DEFAULT NULL,
  `avg_pay_term_m6` double DEFAULT NULL,
  `avg_sales_m6` double DEFAULT NULL,
  `credit_limit` double DEFAULT NULL,
  `account_balance` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `cust_group` text,
  `temp_limit` double DEFAULT NULL,
  `max_aging` text,
  `aging_allowed` double DEFAULT NULL,
  `avg_paid_3` double DEFAULT NULL,
  `revised_cl` double DEFAULT NULL,
  `delta_cl` double DEFAULT NULL,
  `paid_now` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== fin_customers (used_by 9 reports) =====
CREATE TABLE `fin_customers` (
  `id` double DEFAULT NULL,
  `date` text,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `created_by` text,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `parent` text,
  `name` text,
  `ref` text,
  `type` text,
  `commercial_partner_id` double DEFAULT NULL,
  `active` text,
  `is_company` text,
  `cust_group` text,
  `account_balance` double DEFAULT NULL,
  `credit_limit` double DEFAULT NULL,
  `email` text,
  `phone` text,
  `mobile` text,
  `fax` text,
  `street` text,
  `street2` text,
  `city` text,
  `zip` text,
  `sale_warn` text,
  `sale_warn_msg` text,
  `auto_soa` text,
  `auto_soa_log_date` text,
  `country` text,
  `account_status` text,
  `orphan` double DEFAULT NULL,
  `conversion_date` text,
  `custom_trust` text,
  `note` text,
  `credit_term` text,
  `credit_days` double DEFAULT NULL,
  `so_bal` double DEFAULT NULL,
  `datestamp` text,
  `key_account` double DEFAULT NULL,
  `open_days` double DEFAULT NULL,
  `max_aging` double DEFAULT NULL,
  `credit_used` double DEFAULT NULL,
  `ytd_sales` double DEFAULT NULL,
  `Customer` text,
  `status` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rpt_current_stock (used_by 9 reports) =====
CREATE TABLE `rpt_current_stock` (
  `item` text,
  `list_price` double DEFAULT NULL,
  `cost` double DEFAULT NULL,
  `po_price` double DEFAULT NULL,
  `category` text,
  `agency` double DEFAULT NULL,
  `fine_wine` double DEFAULT NULL,
  `odd_end` double DEFAULT NULL,
  `no_ro` double DEFAULT NULL,
  `LW315` double DEFAULT NULL,
  `MAIN` double DEFAULT NULL,
  `ONHAND` double DEFAULT NULL,
  `fcast_in` double DEFAULT NULL,
  `fcast_out` double DEFAULT NULL,
  `available` double DEFAULT NULL,
  `LWQ` double DEFAULT NULL,
  `MTD` double DEFAULT NULL,
  `MTH1` double DEFAULT NULL,
  `MTH2` double DEFAULT NULL,
  `MTH3` double DEFAULT NULL,
  `SUM3` double DEFAULT NULL,
  `SUM6` double DEFAULT NULL,
  `SUM12` double DEFAULT NULL,
  `MTH13` double DEFAULT NULL,
  `SUM1315` double DEFAULT NULL,
  `rate` double DEFAULT NULL,
  `ohp` double DEFAULT NULL,
  `par_stock` double DEFAULT NULL,
  `lead_time` double DEFAULT NULL,
  `rider` double DEFAULT NULL,
  `In Stock_tt` text,
  `m0` double DEFAULT NULL,
  `y0` double DEFAULT NULL,
  `m1` double DEFAULT NULL,
  `y1` double DEFAULT NULL,
  `m2` double DEFAULT NULL,
  `y2` double DEFAULT NULL,
  `m3` double DEFAULT NULL,
  `y3` double DEFAULT NULL,
  `PO_bg` text,
  `PO_fg` text,
  `row_bg` text,
  `row_order` double DEFAULT NULL,
  `local` double DEFAULT NULL,
  `direct` double DEFAULT NULL,
  `direct_sgd_agg` double DEFAULT NULL,
  `po_landed` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_customers (used_by 6 reports) =====
CREATE TABLE `bbz_customers` (
  `id` double DEFAULT NULL,
  `date` text,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `created_by` text,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `parent` text,
  `name` text,
  `ref` text,
  `type` text,
  `commercial_partner_id` double DEFAULT NULL,
  `active` text,
  `is_company` text,
  `cust_group` text,
  `account_balance` double DEFAULT NULL,
  `credit_limit` double DEFAULT NULL,
  `email` text,
  `phone` text,
  `mobile` text,
  `fax` text,
  `street` text,
  `street2` text,
  `city` text,
  `zip` text,
  `sale_warn` text,
  `sale_warn_msg` text,
  `auto_soa` text,
  `auto_soa_log_date` text,
  `country` text,
  `account_status` text,
  `orphan` double DEFAULT NULL,
  `conversion_date` text,
  `custom_trust` text,
  `note` text,
  `credit_term` text,
  `credit_days` double DEFAULT NULL,
  `so_bal` double DEFAULT NULL,
  `datestamp` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== erp_so (used_by 6 reports) =====
CREATE TABLE `erp_so` (
  `id` varchar(30) NOT NULL DEFAULT '',
  `order_id` bigint(20) DEFAULT NULL,
  `date_order` varchar(50) DEFAULT NULL,
  `so_ref` varchar(50) DEFAULT '',
  `partner_id` int(11) DEFAULT NULL,
  `customer` varchar(80) DEFAULT NULL,
  `state` varchar(50) DEFAULT '',
  `cashier` varchar(100) DEFAULT '',
  `employee_id` int(8) DEFAULT NULL,
  `user_id` int(8) DEFAULT NULL,
  `team_id` int(2) DEFAULT '1',
  `item_id` int(11) DEFAULT NULL,
  `product_name` varchar(200) DEFAULT '',
  `product_description` varchar(200) DEFAULT '',
  `qty` double DEFAULT NULL,
  `price_subtotal` double DEFAULT NULL,
  `price_subtotal_incl` double DEFAULT NULL,
  `discount` double DEFAULT NULL,
  `amount_total` double DEFAULT NULL,
  `amount_tax` double DEFAULT NULL,
  `amount_paid` double DEFAULT NULL,
  `amount_tip` double DEFAULT NULL,
  `tax_id` int(4) unsigned DEFAULT '43',
  `payment_term_id` int(2) DEFAULT '28',
  `status` varchar(10) DEFAULT 'done',
  `reason` varchar(20) DEFAULT NULL,
  `note` text,
  `warehouse_id` int(2) DEFAULT '3',
  `client_order_ref` varchar(50) DEFAULT 'Warehouse Cash & Carry',
  `sales_type` varchar(50) DEFAULT 'regular',
  `street` varchar(100) DEFAULT NULL,
  `street2` varchar(100) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `zip` varchar(10) DEFAULT '',
  `terms` int(1) DEFAULT NULL,
  `blocked` varchar(1) DEFAULT '',
  `processed` varchar(1) DEFAULT '',
  `processed_time` varchar(100) NOT NULL DEFAULT '',
  `datestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `in_odoo` varchar(1) DEFAULT NULL,
  `in_error` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbq_invoice_lines (used_by 5 reports) =====
CREATE TABLE `bbq_invoice_lines` (
  `partner_id` double DEFAULT NULL,
  `product_id` double DEFAULT NULL,
  `invoice` text,
  `customer` text,
  `item` text,
  `unit_price` double DEFAULT NULL,
  `quantity` double DEFAULT NULL,
  `sale_price` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `warehouse` text,
  `salesperson` text,
  `user_id` double DEFAULT NULL,
  `item_label` text,
  `category` text,
  `agency` double DEFAULT NULL,
  `fine_wine` double DEFAULT NULL,
  `cust_group` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbx_taxlines (used_by 5 reports) =====
CREATE TABLE `bbx_taxlines` (
  `invoice` text,
  `company` text,
  `invoice_line_id` double DEFAULT NULL,
  `tax_id` double DEFAULT NULL,
  `partner` text,
  `invoice_date` text,
  `state` text,
  `currency_id` double DEFAULT NULL,
  `untaxed_line_amount` double DEFAULT NULL,
  `description` text,
  `tax_code` text,
  `amount` double DEFAULT NULL,
  `tax_type` text,
  `tax_amount` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `datestamp` text,
  `tax_adjust` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_pickings (used_by 5 reports) =====
CREATE TABLE `bbz_pickings` (
  `item_id` double DEFAULT NULL,
  `Item` text,
  `Qty` double DEFAULT NULL,
  `SO` text,
  `SalesType` text,
  `SO Date` text,
  `Customer` text,
  `DO Number` text,
  `DO Status` text,
  `Salesperson` text,
  `invoice_status` text,
  `so_status` text,
  `AutoCut` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_sa_items (used_by 5 reports) =====
CREATE TABLE `bbz_sa_items` (
  `sa_id` text,
  `partner_id` text,
  `item_id` text,
  `item_name` text,
  `Item` text,
  `item_type` text,
  `category` text,
  `customer` text,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `cust_group` text,
  `credit_term` text,
  `credit_limit` double DEFAULT NULL,
  `account_balance` double DEFAULT NULL,
  `Jan` double DEFAULT NULL,
  `Feb` double DEFAULT NULL,
  `Mar` double DEFAULT NULL,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` double DEFAULT NULL,
  `Nov` double DEFAULT NULL,
  `Dec` double DEFAULT NULL,
  `Total` double DEFAULT NULL,
  `year` bigint(20) DEFAULT NULL,
  `type` text,
  `datestamp` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_sal_items_qty (used_by 5 reports) =====
CREATE TABLE `bbz_sal_items_qty` (
  `Item` text,
  `Type` text,
  `Year` double DEFAULT NULL,
  `Jan` double DEFAULT NULL,
  `Feb` double DEFAULT NULL,
  `Mar` double DEFAULT NULL,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` double DEFAULT NULL,
  `Nov` double DEFAULT NULL,
  `Dec` double DEFAULT NULL,
  `Total` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_stock_lots_all (used_by 5 reports) =====
CREATE TABLE `bbz_stock_lots_all` (
  `ID` double DEFAULT NULL,
  `location_id` double DEFAULT NULL,
  `Item` text,
  `Lot` text,
  `Permit` text,
  `Location` text,
  `Qty` double DEFAULT NULL,
  `Cost` double DEFAULT NULL,
  `Value` double DEFAULT NULL,
  `Move Date` text,
  `Time Stamp` text,
  `Warehouse` text,
  `item_label` text,
  `category` text,
  `pack_size` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_unit_costs (used_by 5 reports) =====
CREATE TABLE `bbz_unit_costs` (
  `ID` double DEFAULT NULL,
  `Item` text,
  `DP Benchmark` double DEFAULT NULL,
  `DF Benchmark` double DEFAULT NULL,
  `Max. Cost` double DEFAULT NULL,
  `Min. Cost` double DEFAULT NULL,
  `Variance` double DEFAULT NULL,
  `Warehouse` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rpt_sales_margins (used_by 5 reports) =====
CREATE TABLE `rpt_sales_margins` (
  `ID` text,
  `Customer` text,
  `Type` text,
  `category` text,
  `Year` double DEFAULT NULL,
  `Jan` text,
  `Feb` text,
  `Mar` text,
  `Apr` text,
  `May` text,
  `Jun` text,
  `Jul` text,
  `Aug` text,
  `Sep` text,
  `Oct` text,
  `Nov` text,
  `Dec` text,
  `Total` text,
  `salesperson` text,
  `user_id` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== sku_performance (used_by 5 reports) =====
CREATE TABLE `sku_performance` (
  `Category` text,
  `Item` text,
  `agency` double DEFAULT NULL,
  `fine_wine` double DEFAULT NULL,
  `SUM1315` double DEFAULT NULL,
  `SUM3` double DEFAULT NULL,
  `P1` double DEFAULT NULL,
  `P1_delta` double DEFAULT NULL,
  `MTH13` double DEFAULT NULL,
  `MTH1` double DEFAULT NULL,
  `P2` double DEFAULT NULL,
  `P2_delta` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbx_landed_costs (used_by 4 reports) =====
CREATE TABLE `bbx_landed_costs` (
  `ref` text,
  `lc_type` text,
  `item` text,
  `item_id` bigint(20) DEFAULT NULL,
  `lc` double DEFAULT NULL,
  `qty` bigint(20) DEFAULT NULL,
  `added_unit_cost` double DEFAULT NULL,
  `datestamp` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_barcodes (used_by 4 reports) =====
CREATE TABLE `bbz_barcodes` (
  `item_id` double DEFAULT NULL,
  `item_name` text,
  `item_label` text,
  `category` text,
  `active` text,
  `barcode` double DEFAULT NULL,
  `datestamp` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_compliance (used_by 4 reports) =====
CREATE TABLE `bbz_compliance` (
  `partner_id` double DEFAULT NULL,
  `customer` text,
  `Total` double DEFAULT NULL,
  `Jan` double DEFAULT NULL,
  `Feb` double DEFAULT NULL,
  `Mar` double DEFAULT NULL,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` double DEFAULT NULL,
  `Nov` double DEFAULT NULL,
  `Dec` double DEFAULT NULL,
  `salesperson` text,
  `user_id` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_current_stock (used_by 4 reports) =====
CREATE TABLE `bbz_current_stock` (
  `item` text,
  `list_price` double DEFAULT NULL,
  `cost` double DEFAULT NULL,
  `po_price` double DEFAULT NULL,
  `category` text,
  `agency` double DEFAULT NULL,
  `fine_wine` double DEFAULT NULL,
  `odd_end` double DEFAULT NULL,
  `no_ro` double DEFAULT NULL,
  `LW315` double DEFAULT NULL,
  `MAIN` double DEFAULT NULL,
  `ONHAND` double DEFAULT NULL,
  `fcast_in` double DEFAULT NULL,
  `fcast_out` double DEFAULT NULL,
  `available` double DEFAULT NULL,
  `LWQ` double DEFAULT NULL,
  `MTD` double DEFAULT NULL,
  `MTH1` double DEFAULT NULL,
  `MTH2` double DEFAULT NULL,
  `MTH3` double DEFAULT NULL,
  `SUM3` double DEFAULT NULL,
  `SUM6` double DEFAULT NULL,
  `SUM12` double DEFAULT NULL,
  `MTH13` double DEFAULT NULL,
  `SUM1315` double DEFAULT NULL,
  `rate` double DEFAULT NULL,
  `ohp` double DEFAULT NULL,
  `par_stock` double DEFAULT NULL,
  `lead_time` double DEFAULT NULL,
  `rider` double DEFAULT NULL,
  `In Stock_tt` text,
  `m0` double DEFAULT NULL,
  `y0` double DEFAULT NULL,
  `m1` double DEFAULT NULL,
  `y1` double DEFAULT NULL,
  `m2` double DEFAULT NULL,
  `y2` double DEFAULT NULL,
  `m3` double DEFAULT NULL,
  `y3` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_revenue (used_by 4 reports) =====
CREATE TABLE `bbz_revenue` (
  `Year` double DEFAULT NULL,
  `Department` text,
  `Jan` text,
  `Feb` text,
  `Mar` text,
  `Apr` text,
  `May` text,
  `Jun` text,
  `Jul` text,
  `Aug` text,
  `Sep` text,
  `Oct` text,
  `Nov` text,
  `Dec` text,
  `Total` text,
  `datestamp` text,
  `row_bg` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_stock_ro (used_by 4 reports) =====
CREATE TABLE `bbz_stock_ro` (
  `item` text,
  `RSP` double DEFAULT NULL,
  `cost` double DEFAULT NULL,
  `po_price` double DEFAULT NULL,
  `LWQ` double DEFAULT NULL,
  `MTD` double DEFAULT NULL,
  `MTH1` double DEFAULT NULL,
  `MTH2` double DEFAULT NULL,
  `MTH3` double DEFAULT NULL,
  `SUM3` double DEFAULT NULL,
  `SUM6` double DEFAULT NULL,
  `SUM12` double DEFAULT NULL,
  `ONHAND` double DEFAULT NULL,
  `ohp` double DEFAULT NULL,
  `rop` double DEFAULT NULL,
  `moq` double DEFAULT NULL,
  `on_order` double DEFAULT NULL,
  `mths_ordered` double DEFAULT NULL,
  `ETA` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_user_log (used_by 4 reports) =====
CREATE TABLE `bbz_user_log` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `login_id` varchar(100) DEFAULT '',
  `password` varchar(100) DEFAULT '',
  `user_name` varchar(100) DEFAULT '',
  `full_name` varchar(100) DEFAULT '',
  `ip` varchar(20) DEFAULT '',
  `log_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=222138 DEFAULT CHARSET=latin1;

-- ===== rmp_orders (used_by 4 reports) =====
CREATE TABLE `rmp_orders` (
  `cust_id` bigint(20) DEFAULT NULL,
  `id` double DEFAULT NULL,
  `order_date` text,
  `order_number` text,
  `bill_name` text,
  `ship_name` text,
  `amount_subtotal` double DEFAULT NULL,
  `amount_freight` double DEFAULT NULL,
  `amount_delivery` double DEFAULT NULL,
  `ship_duty` double DEFAULT NULL,
  `ship_tax` double DEFAULT NULL,
  `amount_total` double DEFAULT NULL,
  `payment_method` text,
  `delivery_address` text,
  `ship_contact` text,
  `ship_self` text,
  `delivery_comments` text,
  `email` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rpt_revenue (used_by 4 reports) =====
CREATE TABLE `rpt_revenue` (
  `Year` double DEFAULT NULL,
  `Department` text,
  `Jan` text,
  `Feb` text,
  `Mar` text,
  `Apr` text,
  `May` text,
  `Jun` text,
  `Jul` text,
  `Aug` text,
  `Sep` text,
  `Oct` text,
  `Nov` text,
  `Dec` text,
  `Total` text,
  `datestamp` text,
  `row_bg` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbm_payments (used_by 3 reports) =====
CREATE TABLE `bbm_payments` (
  `date` text,
  `payment_date` text,
  `inv_date` text,
  `name` text,
  `cust_group` text,
  `acct_status` text,
  `due_date` text,
  `payment_term_id` bigint(20) DEFAULT NULL,
  `pay_term` text,
  `payment_delta` bigint(20) DEFAULT NULL,
  `payment_id` bigint(20) DEFAULT NULL,
  `invoice_id` bigint(20) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `payment_name` text,
  `number` text,
  `partner` text,
  `payment_mode_id` bigint(20) DEFAULT NULL,
  `payment_memo` text,
  `move_name` text,
  `pay_curr` text,
  `pay_amount` double DEFAULT NULL,
  `inv_curr` text,
  `inv_amount` double DEFAULT NULL,
  `partner_type` text,
  `payment_type` text,
  `datestamp` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_collections (used_by 3 reports) =====
CREATE TABLE `bbz_collections` (
  `invoice` text,
  `product_id` double DEFAULT NULL,
  `partner_id` double DEFAULT NULL,
  `customer` text,
  `sales_type` text,
  `item` text,
  `sale_price` double DEFAULT NULL,
  `cogs_amt` double DEFAULT NULL,
  `quantity` double DEFAULT NULL,
  `invoice_date` text,
  `payment_date` text,
  `pay_days` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `warehouse` text,
  `cust_group` text,
  `credit_term` text,
  `credit_days` double DEFAULT NULL,
  `account_status` text,
  `gp` double DEFAULT NULL,
  `within_term` text,
  `acct_status` text,
  `psp` double DEFAULT NULL,
  `profit_share` double DEFAULT NULL,
  `cr_note` double DEFAULT NULL,
  `marcomm` double DEFAULT NULL,
  `anp` double DEFAULT NULL,
  `sample` double DEFAULT NULL,
  `donation` double DEFAULT NULL,
  `credit_card` double DEFAULT NULL,
  `max_gp` double DEFAULT NULL,
  `agency` double DEFAULT NULL,
  `category` text,
  `mwcc` text,
  `agency_addon` double DEFAULT NULL,
  `mwcc_ps` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_credit_notes (used_by 3 reports) =====
CREATE TABLE `bbz_credit_notes` (
  `Invoice` text,
  `CN` text,
  `Remarks` text,
  `Item` text,
  `Warehouse` text,
  `Qty<BR>Invoiced` double DEFAULT NULL,
  `Qty<BR>CN` double DEFAULT NULL,
  `PS` double DEFAULT NULL,
  `cn_deduction` double DEFAULT NULL,
  `Month` double DEFAULT NULL,
  `Year` double DEFAULT NULL,
  `Salesperson` text,
  `user_id` double DEFAULT NULL,
  `sponsorship` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_ps (used_by 3 reports) =====
CREATE TABLE `bbz_ps` (
  `year` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `team` text,
  `salesperson` text,
  `gross_sales` double DEFAULT NULL,
  `collections_all` double DEFAULT NULL,
  `collections_conv` double DEFAULT NULL,
  `within_term` double DEFAULT NULL,
  `gross_profit` double DEFAULT NULL,
  `profit_share` double DEFAULT NULL,
  `credit_note` double DEFAULT NULL,
  `marcomm` double DEFAULT NULL,
  `AnP` double DEFAULT NULL,
  `sponsorship` double DEFAULT NULL,
  `credit_card` double DEFAULT NULL,
  `donation` double DEFAULT NULL,
  `ServiceCN` double DEFAULT NULL,
  `odds_ends` double DEFAULT NULL,
  `ag_spirit` double DEFAULT NULL,
  `water` double DEFAULT NULL,
  `sale_trade` double DEFAULT NULL,
  `new_accounts` double DEFAULT NULL,
  `min_accounts` double DEFAULT NULL,
  `gross_ps` double DEFAULT NULL,
  `entertainment` double DEFAULT NULL,
  `agency_addon` double DEFAULT NULL,
  `pcnt_agency_wine` double DEFAULT NULL,
  `pcnt_agency_spirit` double DEFAULT NULL,
  `rm_leads` double DEFAULT NULL,
  `datestamp` text,
  `cs_storage` double DEFAULT NULL,
  `ag_addon_flag` double DEFAULT NULL,
  `teamsort` double DEFAULT NULL,
  `row_bg` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_ps_lines (used_by 3 reports) =====
CREATE TABLE `bbz_ps_lines` (
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `partner_id` double DEFAULT NULL,
  `partner_name` text,
  `origin` text,
  `sales_type` text,
  `invoice` text,
  `payment_ref` text,
  `invoice_date` text,
  `payment_date` text,
  `inv_amount` double DEFAULT NULL,
  `payterms` double DEFAULT NULL,
  `payment_delta` double DEFAULT NULL,
  `ps_eligible` double DEFAULT NULL,
  `gross_profit` double DEFAULT NULL,
  `profit_share` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_so (used_by 3 reports) =====
CREATE TABLE `bbz_so` (
  `so` varchar(20) DEFAULT NULL,
  `partner_id` double DEFAULT NULL,
  `invoice` varchar(30) DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `sales_type` text,
  `date_order` text,
  `customer` varchar(60) DEFAULT NULL,
  `invoice_status` text,
  `so_state` text,
  `amount_untaxed` double DEFAULT NULL,
  `amount_total` double DEFAULT NULL,
  `warehouse_id` double DEFAULT NULL,
  `so_margin` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `status` text,
  `state` text,
  `salesperson` text,
  `credit_note` text,
  `amount_cn` double DEFAULT NULL,
  `gp` double DEFAULT NULL,
  `so_sales` double DEFAULT NULL,
  `agency_wine` double DEFAULT NULL,
  `agency_spirit` double DEFAULT NULL,
  `odd_end` double DEFAULT NULL,
  `water` double DEFAULT NULL,
  `om_wine` double DEFAULT NULL,
  `om_spirit` double DEFAULT NULL,
  `cust_group` text,
  `account_status` text,
  `mwcc` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_soa (used_by 3 reports) =====
CREATE TABLE `bbz_soa` (
  `ID` double DEFAULT NULL,
  `Partner` text,
  `invoice_id` double DEFAULT NULL,
  `doc_date` text,
  `Document Reference` text,
  `Comments` text,
  `currency` text,
  `Doc Amount` double DEFAULT NULL,
  `Paid Amount` double DEFAULT NULL,
  `Balance Due` double DEFAULT NULL,
  `user_id` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_stock_lots (used_by 3 reports) =====
CREATE TABLE `bbz_stock_lots` (
  `location_id` double DEFAULT NULL,
  `ID` double DEFAULT NULL,
  `Item` text,
  `Lot` text,
  `Permit` text,
  `Location` text,
  `Qty` double DEFAULT NULL,
  `Cost` double DEFAULT NULL,
  `Value` double DEFAULT NULL,
  `Move Date` text,
  `Time Stamp` text,
  `Warehouse` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== cso_item_prices (used_by 3 reports) =====
CREATE TABLE `cso_item_prices` (
  `item_id` bigint(20) DEFAULT NULL,
  `item_name` text,
  `display_name` text,
  `hide_cso` text,
  `hide_ui` text,
  `seq` bigint(20) DEFAULT NULL,
  `offer_price` bigint(20) DEFAULT NULL,
  `volume_discount` text,
  `on_offer` text,
  `offer_text` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rmp_order_lines (used_by 3 reports) =====
CREATE TABLE `rmp_order_lines` (
  `order_id` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `item_id` text,
  `cocd` double DEFAULT NULL,
  `display_name` text,
  `vintage` text,
  `qty` double DEFAULT NULL,
  `unit_price` double DEFAULT NULL,
  `w_gst` double DEFAULT NULL,
  `price_line_total` double DEFAULT NULL,
  `format` text,
  `item_name` text,
  `email` text,
  `order_number` text,
  `bill_name` text,
  `amount_total` double DEFAULT NULL,
  `fx_price` double DEFAULT NULL,
  `fx_curr` text,
  `fx_rate` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbc_parstock (used_by 2 reports) =====
CREATE TABLE `bbc_parstock` (
  `coo` text,
  `country` text,
  `min_stock` double DEFAULT NULL,
  `par_stock` bigint(20) DEFAULT NULL,
  `lead_time` double DEFAULT NULL,
  `max_stock` bigint(20) DEFAULT NULL,
  `datestamp` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbm_openpo (used_by 2 reports) =====
CREATE TABLE `bbm_openpo` (
  `date` text,
  `po` text,
  `partner_ref` text,
  `vendor_id` double DEFAULT NULL,
  `vendor` text,
  `country` text,
  `order_date` text,
  `delivery_date` text,
  `line_id` double DEFAULT NULL,
  `item_id` double DEFAULT NULL,
  `item_name` text,
  `curr` text,
  `unit_price` double DEFAULT NULL,
  `order_qty` double DEFAULT NULL,
  `recv_qty` double DEFAULT NULL,
  `price_subtotal` double DEFAULT NULL,
  `price_tax` double DEFAULT NULL,
  `price_total` double DEFAULT NULL,
  `po_status` text,
  `invoice_status` text,
  `name` text,
  `datestamp` text,
  `local_sgd` double DEFAULT NULL,
  `direct_sgd` double DEFAULT NULL,
  `rate` double DEFAULT NULL,
  `po_sgd` double DEFAULT NULL,
  `item_label` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbt_invoices (used_by 2 reports) =====
CREATE TABLE `bbt_invoices` (
  `id` double DEFAULT NULL,
  `partner_id` double DEFAULT NULL,
  `origin` text,
  `sales_type` text,
  `mwcc` text,
  `invoice` text,
  `invoice_type` text,
  `state` text,
  `invoice_date` text,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `unit_price` double DEFAULT NULL,
  `sale_price_doc` double DEFAULT NULL,
  `sale_price` double DEFAULT NULL,
  `customer` text,
  `account_id` double DEFAULT NULL,
  `revenue_type` text,
  `product_id` double DEFAULT NULL,
  `item` text,
  `rsp` double DEFAULT NULL,
  `quantity` double DEFAULT NULL,
  `invoice_id` double DEFAULT NULL,
  `warehouse` text,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `commercial_partner_id` double DEFAULT NULL,
  `item_label` text,
  `sap_cogs` double DEFAULT NULL,
  `df_cogs` double DEFAULT NULL,
  `bm_cogs` double DEFAULT NULL,
  `cogs_amt` double DEFAULT NULL,
  `odoo_cogs` double DEFAULT NULL,
  `unit_cogs` double DEFAULT NULL,
  `gp` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbx_invoice_lines (used_by 2 reports) =====
CREATE TABLE `bbx_invoice_lines` (
  `partner_id` double DEFAULT NULL,
  `id` double DEFAULT NULL,
  `origin` text,
  `sales_type` text,
  `invoice` text,
  `invoice_type` text,
  `state` text,
  `invoice_date` text,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `unit_price` double DEFAULT NULL,
  `sale_price_doc` double DEFAULT NULL,
  `sale_price` double DEFAULT NULL,
  `customer` text,
  `account_id` double DEFAULT NULL,
  `revenue_type` text,
  `product_id` double DEFAULT NULL,
  `item` text,
  `rsp` double DEFAULT NULL,
  `quantity` double DEFAULT NULL,
  `invoice_id` double DEFAULT NULL,
  `warehouse` text,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `datestamp` text,
  `commercial_partner_id` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbx_items_blocked (used_by 2 reports) =====
CREATE TABLE `bbx_items_blocked` (
  `id` bigint(20) DEFAULT NULL,
  `name` text,
  `message` text,
  `sale_warning` text,
  `active` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbx_open_invoices (used_by 2 reports) =====
CREATE TABLE `bbx_open_invoices` (
  `number` text,
  `partner_id` bigint(20) DEFAULT NULL,
  `partner` text,
  `invoice_date` text,
  `due_date` text,
  `days_ageing` bigint(20) DEFAULT NULL,
  `payment_term_id` bigint(20) DEFAULT NULL,
  `payment_term` text,
  `origin` text,
  `sales_type` text,
  `user_id` bigint(20) DEFAULT NULL,
  `salesperson` text,
  `name` text,
  `invoice_amount` double DEFAULT NULL,
  `amount_paid` double DEFAULT NULL,
  `amount_due` double DEFAULT NULL,
  `credit_limit` double DEFAULT NULL,
  `created_by` text,
  `remarks` text,
  `days_open` text,
  `datestamp` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbx_po (used_by 2 reports) =====
CREATE TABLE `bbx_po` (
  `date` text,
  `po` text,
  `partner_ref` text,
  `vendor_id` bigint(20) DEFAULT NULL,
  `vendor` text,
  `country` text,
  `order_date` text,
  `delivery_date` text,
  `line_id` bigint(20) DEFAULT NULL,
  `item_id` bigint(20) DEFAULT NULL,
  `item_name` text,
  `curr` text,
  `unit_price` double DEFAULT NULL,
  `order_qty` bigint(20) DEFAULT NULL,
  `recv_qty` bigint(20) DEFAULT NULL,
  `price_subtotal` double DEFAULT NULL,
  `price_tax` double DEFAULT NULL,
  `price_total` double DEFAULT NULL,
  `po_status` text,
  `invoice_status` text,
  `name` text,
  `datestamp` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_data_all (used_by 2 reports) =====
CREATE TABLE `bbz_data_all` (
  `id` double DEFAULT NULL,
  `Alert` text,
  `Now` double DEFAULT NULL,
  `Year` bigint(20) DEFAULT NULL,
  `Jan` double DEFAULT NULL,
  `Feb` double DEFAULT NULL,
  `Mar` double DEFAULT NULL,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` double DEFAULT NULL,
  `Nov` double DEFAULT NULL,
  `Dec` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_gp_all (used_by 2 reports) =====
CREATE TABLE `bbz_gp_all` (
  `KPI` varchar(100) DEFAULT NULL,
  `Jan` double DEFAULT NULL,
  `Feb` double DEFAULT NULL,
  `Mar` double DEFAULT NULL,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` double DEFAULT NULL,
  `Nov` double DEFAULT NULL,
  `Dec` double DEFAULT NULL,
  `Total` varchar(20) DEFAULT NULL,
  `row_bg` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_gp_rm (used_by 2 reports) =====
CREATE TABLE `bbz_gp_rm` (
  `user_id` text,
  `year` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `gsales` double DEFAULT NULL,
  `gprofit` double DEFAULT NULL,
  `gmargin` double DEFAULT NULL,
  `salesperson` text,
  `team` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_key_accounts (used_by 2 reports) =====
CREATE TABLE `bbz_key_accounts` (
  `partner_id` double DEFAULT NULL,
  `customer` text,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `Jan` double DEFAULT NULL,
  `Feb` double DEFAULT NULL,
  `Mar` double DEFAULT NULL,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` double DEFAULT NULL,
  `Nov` double DEFAULT NULL,
  `Dec` double DEFAULT NULL,
  `Total` double DEFAULT NULL,
  `Year` bigint(20) DEFAULT NULL,
  `Jan_tt` text,
  `Feb_tt` text,
  `Mar_tt` text,
  `Apr_tt` text,
  `May_tt` text,
  `Jun_tt` text,
  `Jul_tt` text,
  `Aug_tt` text,
  `Sep_tt` text,
  `Oct_tt` text,
  `Nov_tt` text,
  `Dec_tt` text,
  `key_account` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_key_sku (used_by 2 reports) =====
CREATE TABLE `bbz_key_sku` (
  `item` text,
  `year` double DEFAULT NULL,
  `Total` double DEFAULT NULL,
  `Jan` double DEFAULT NULL,
  `Feb` double DEFAULT NULL,
  `Mar` double DEFAULT NULL,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` double DEFAULT NULL,
  `Nov` double DEFAULT NULL,
  `Dec` double DEFAULT NULL,
  `Jan_tt` text,
  `Feb_tt` text,
  `Mar_tt` text,
  `Apr_tt` text,
  `May_tt` text,
  `Jun_tt` text,
  `Jul_tt` text,
  `Aug_tt` text,
  `Sep_tt` text,
  `Oct_tt` text,
  `Nov_tt` text,
  `Dec_tt` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_openpo (used_by 2 reports) =====
CREATE TABLE `bbz_openpo` (
  `Item` text,
  `Category` text,
  `Reference` text,
  `PO` text,
  `Ordered Date` text,
  `Ordered Qty` double DEFAULT NULL,
  `ETA` text,
  `Month` text,
  `Year` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_outlets (used_by 2 reports) =====
CREATE TABLE `bbz_outlets` (
  `partner_id` double DEFAULT NULL,
  `customer` text,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `account_status` text,
  `cust_group` text,
  `MTH15` double DEFAULT NULL,
  `MTH14` double DEFAULT NULL,
  `MTH13` double DEFAULT NULL,
  `MTH4` double DEFAULT NULL,
  `MTH3` double DEFAULT NULL,
  `MTH2` double DEFAULT NULL,
  `MTH1` double DEFAULT NULL,
  `AVG3` double DEFAULT NULL,
  `AVG3P` double DEFAULT NULL,
  `P1` double DEFAULT NULL,
  `P2` double DEFAULT NULL,
  `P3` double DEFAULT NULL,
  `P4` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_profits (used_by 2 reports) =====
CREATE TABLE `bbz_profits` (
  `year` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `team` text,
  `salesperson` text,
  `gross_sales` double DEFAULT NULL,
  `collections_all` double DEFAULT NULL,
  `collections_conv` double DEFAULT NULL,
  `within_term` double DEFAULT NULL,
  `gross_profit` double DEFAULT NULL,
  `profit_share` double DEFAULT NULL,
  `credit_note` double DEFAULT NULL,
  `marcomm` double DEFAULT NULL,
  `AnP` double DEFAULT NULL,
  `sponsorship` double DEFAULT NULL,
  `credit_card` double DEFAULT NULL,
  `donation` double DEFAULT NULL,
  `ServiceCN` double DEFAULT NULL,
  `odds_ends` double DEFAULT NULL,
  `ag_spirit` double DEFAULT NULL,
  `water` double DEFAULT NULL,
  `sale_trade` double DEFAULT NULL,
  `new_accounts` double DEFAULT NULL,
  `min_accounts` double DEFAULT NULL,
  `gross_ps` double DEFAULT NULL,
  `entertainment` double DEFAULT NULL,
  `agency_addon` double DEFAULT NULL,
  `pcnt_agency_wine` double DEFAULT NULL,
  `pcnt_agency_spirit` double DEFAULT NULL,
  `rm_leads` double DEFAULT NULL,
  `datestamp` text,
  `cs_storage` double DEFAULT NULL,
  `ag_addon_flag` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_rm_perf_avg (used_by 2 reports) =====
CREATE TABLE `bbz_rm_perf_avg` (
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `sales` double DEFAULT NULL,
  `trade` double DEFAULT NULL,
  `corp` double DEFAULT NULL,
  `agency_wine` double DEFAULT NULL,
  `agency_spirit` double DEFAULT NULL,
  `om_wine` double DEFAULT NULL,
  `om_spirit` double DEFAULT NULL,
  `odd_end` double DEFAULT NULL,
  `water` double DEFAULT NULL,
  `gm` double DEFAULT NULL,
  `gross_ps` double DEFAULT NULL,
  `ps_loss` double DEFAULT NULL,
  `pcnt_trade` double DEFAULT NULL,
  `pcnt_corp` double DEFAULT NULL,
  `pcnt_agency_wine` double DEFAULT NULL,
  `pcnt_agency_spirit` double DEFAULT NULL,
  `pcnt_om_wine` double DEFAULT NULL,
  `pcnt_om_spirit` double DEFAULT NULL,
  `pcnt_odd_end` double DEFAULT NULL,
  `pcnt_water` double DEFAULT NULL,
  `pcnt_gm` double DEFAULT NULL,
  `pcnt_ps_loss` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_sales_perf (used_by 2 reports) =====
CREATE TABLE `bbz_sales_perf` (
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `Jan` double DEFAULT NULL,
  `Feb` double DEFAULT NULL,
  `Mar` double DEFAULT NULL,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` double DEFAULT NULL,
  `Nov` double DEFAULT NULL,
  `Dec` double DEFAULT NULL,
  `Total` double DEFAULT NULL,
  `Year` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_sales_quota (used_by 2 reports) =====
CREATE TABLE `bbz_sales_quota` (
  `user_id` double DEFAULT NULL,
  `so_invoiced` double DEFAULT NULL,
  `so_uninvoiced` double DEFAULT NULL,
  `so_total` double DEFAULT NULL,
  `month` bigint(20) DEFAULT NULL,
  `year` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_stock_adjust (used_by 2 reports) =====
CREATE TABLE `bbz_stock_adjust` (
  `product_id` double DEFAULT NULL,
  `dp_in` double DEFAULT NULL,
  `dp_out` double DEFAULT NULL,
  `item_name` text,
  `rsp` double DEFAULT NULL,
  `df_cost` double DEFAULT NULL,
  `dp_cost` double DEFAULT NULL,
  `dp_net` double DEFAULT NULL,
  `dp_value` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== chk_pos_rm (used_by 2 reports) =====
CREATE TABLE `chk_pos_rm` (
  `so` text,
  `rm` bigint(20) DEFAULT NULL,
  `rm_pos` bigint(20) DEFAULT NULL,
  `partner_id` bigint(20) DEFAULT NULL,
  `date_order` text,
  `customer` text,
  `rm_name_pos` text,
  `rm_name_odoo` text,
  `cashier` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== cso_item_attr (used_by 2 reports) =====
CREATE TABLE `cso_item_attr` (
  `item_id` bigint(20) DEFAULT NULL,
  `item_name` text,
  `item_group` text,
  `wine_type` text,
  `vintage` text,
  `ratings` text,
  `points` text,
  `maturity` text,
  `region` text,
  `country` text,
  `appellation` text,
  `alc_vol` text,
  `format` text,
  `producer` text,
  `varietal` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== htb_pos_invoices (used_by 2 reports) =====
CREATE TABLE `htb_pos_invoices` (
  `employee_id` bigint(20) DEFAULT NULL,
  `ref` text,
  `product_id` bigint(20) DEFAULT NULL,
  `partner_id` bigint(20) DEFAULT NULL,
  `name` text,
  `order_id` bigint(20) DEFAULT NULL,
  `date_order` text,
  `state` text,
  `cashier` text,
  `amount_total` double DEFAULT NULL,
  `amount_tax` double DEFAULT NULL,
  `amount_paid` double DEFAULT NULL,
  `tip_amount` double DEFAULT NULL,
  `parent_state` text,
  `line_id` bigint(20) DEFAULT NULL,
  `price_unit` double DEFAULT NULL,
  `qty` double DEFAULT NULL,
  `price_subtotal` double DEFAULT NULL,
  `price_subtotal_incl` double DEFAULT NULL,
  `discount` double DEFAULT NULL,
  `full_product_name` text,
  `open_item_des` text,
  `create_uid` bigint(20) DEFAULT NULL,
  `create_date` text,
  `write_date` text,
  `partner_name` text,
  `display_name` text,
  `last_name` text,
  `street` text,
  `email` text,
  `phone` text,
  `is_company` tinyint(4) DEFAULT NULL,
  `product_name` text,
  `item_id` text,
  `salesperson_id` double DEFAULT NULL,
  `login` text,
  `user_id` double DEFAULT NULL,
  `note` text,
  KEY `idx_htb_pos_order_id` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== htb_pos_orders (used_by 2 reports) =====
CREATE TABLE `htb_pos_orders` (
  `employee_id` bigint(20) DEFAULT NULL,
  `ref` text,
  `product_id` bigint(20) DEFAULT NULL,
  `partner_id` bigint(20) DEFAULT NULL,
  `order_id` bigint(20) DEFAULT NULL,
  `date_order` text,
  `name` text,
  `state` text,
  `cashier` text,
  `amount_total` double DEFAULT NULL,
  `amount_tax` double DEFAULT NULL,
  `amount_paid` double DEFAULT NULL,
  `tip_amount` double DEFAULT NULL,
  `line_id` bigint(20) DEFAULT NULL,
  `price_unit` double DEFAULT NULL,
  `qty` double DEFAULT NULL,
  `price_subtotal` double DEFAULT NULL,
  `price_subtotal_incl` double DEFAULT NULL,
  `discount` double DEFAULT NULL,
  `full_product_name` text,
  `open_item_des` text,
  `create_uid` bigint(20) DEFAULT NULL,
  `create_date` text,
  `write_date` text,
  `product_price_unit` double DEFAULT NULL,
  `partner_name` text,
  `display_name` text,
  `last_name` text,
  `street` text,
  `email` text,
  `phone` text,
  `is_company` tinyint(4) DEFAULT NULL,
  `product_name` text,
  `item_id` text,
  `salesperson_id` double DEFAULT NULL,
  `login` text,
  `user_id` double DEFAULT NULL,
  `note` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== lvex_item_master (used_by 2 reports) =====
CREATE TABLE `lvex_item_master` (
  `LWIN` text,
  `Item` text,
  `Vintage` text,
  `format` text,
  `lvex_cost` double DEFAULT NULL,
  `landed_cost` double DEFAULT NULL,
  `forex_rate` double DEFAULT NULL,
  `base_price` double DEFAULT NULL,
  `offer_price` double DEFAULT NULL,
  `Category` text,
  `country` text,
  `Region` text,
  `Qty` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== pos_items (used_by 2 reports) =====
CREATE TABLE `pos_items` (
  `item_id` double DEFAULT NULL,
  `item_name` text,
  `category` text,
  `agency` double DEFAULT NULL,
  `fine_wine` double DEFAULT NULL,
  `MAIN` double DEFAULT NULL,
  `ONHAND` double DEFAULT NULL,
  `cost` double DEFAULT NULL,
  `rsp` double DEFAULT NULL,
  `list_price` double DEFAULT NULL,
  `display_name` text,
  `web_price` double DEFAULT NULL,
  `volume_discount` text,
  `mwcc_price` text,
  `img` text,
  `pos_price` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== pos_rounding (used_by 2 reports) =====
CREATE TABLE `pos_rounding` (
  `so` text,
  `date_order` text,
  `pos_order` double DEFAULT NULL,
  `invoice` text,
  `odoo_invoice` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rm_leads (used_by 2 reports) =====
CREATE TABLE `rm_leads` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) DEFAULT '',
  `last_name` varchar(50) DEFAULT '',
  `company` varchar(100) DEFAULT '',
  `mobile` varchar(100) DEFAULT '',
  `email` varchar(100) DEFAULT '',
  `cust_type` varchar(100) DEFAULT '',
  `salesperson` varchar(50) DEFAULT '',
  `user_id` int(4) DEFAULT NULL,
  `active` int(11) DEFAULT NULL,
  `del_flag` int(11) DEFAULT NULL,
  `comments` varchar(255) DEFAULT NULL,
  `datestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `bb_stamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37131 DEFAULT CHARSET=latin1;

-- ===== rpt_aging_summary (used_by 2 reports) =====
CREATE TABLE `rpt_aging_summary` (
  `partner_id` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `Salesperson` text,
  `Customer` text,
  `Credit Limit` double DEFAULT NULL,
  `Credit Term` text,
  `erp_aging` double DEFAULT NULL,
  `Max. Aging` double DEFAULT NULL,
  `Within Term` double DEFAULT NULL,
  `Overdue` double DEFAULT NULL,
  `Total Due` double DEFAULT NULL,
  `note` text,
  `custom_trust` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rpt_gstlines (used_by 2 reports) =====
CREATE TABLE `rpt_gstlines` (
  `Company` text,
  `Year` double DEFAULT NULL,
  `Month` double DEFAULT NULL,
  `TaxCode` text,
  `Invoice Date` text,
  `Invoice` text,
  `Customer` text,
  `Untaxed Amount` text,
  `Tax` text,
  `Invoice Amount` text,
  `Type` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rpt_invoices (used_by 2 reports) =====
CREATE TABLE `rpt_invoices` (
  `user_id` double DEFAULT NULL,
  `partner_id` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `date_invoice` text,
  `Invoice` text,
  `SO` text,
  `Customer` text,
  `sales_type` text,
  `type` text,
  `currency` text,
  `amount_untaxed` double DEFAULT NULL,
  `tax` double DEFAULT NULL,
  `amount_total` double DEFAULT NULL,
  `due` double DEFAULT NULL,
  `state` text,
  `warehouse_id` double DEFAULT NULL,
  `cust_group` text,
  `commercial_partner_id` double DEFAULT NULL,
  `credit_term` text,
  `salesperson` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rpt_report_log (used_by 2 reports) =====
CREATE TABLE `rpt_report_log` (
  `User` text,
  `Report ID` text,
  `Report` text,
  `Accessed Date` text,
  `Accessed Time` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rpt_revenue_all (used_by 2 reports) =====
CREATE TABLE `rpt_revenue_all` (
  `Department` text,
  `Customer` text,
  `Salesperson` text,
  `Year` double DEFAULT NULL,
  `Jan` text,
  `Feb` text,
  `Mar` text,
  `Apr` text,
  `May` text,
  `Jun` text,
  `Jul` text,
  `Aug` text,
  `Sep` text,
  `Oct` text,
  `Nov` text,
  `Dec` text,
  `Total` double DEFAULT NULL,
  `user_id` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rpt_revenue_all_x (used_by 2 reports) =====
CREATE TABLE `rpt_revenue_all_x` (
  `Department` text,
  `Customer` text,
  `Salesperson` text,
  `Year` double DEFAULT NULL,
  `Jan` double DEFAULT NULL,
  `Feb` double DEFAULT NULL,
  `Mar` double DEFAULT NULL,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` double DEFAULT NULL,
  `Nov` double DEFAULT NULL,
  `Dec` double DEFAULT NULL,
  `Total` double DEFAULT NULL,
  `user_id` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rpt_revenue_rmz (used_by 2 reports) =====
CREATE TABLE `rpt_revenue_rmz` (
  `user_id` double DEFAULT NULL,
  `Salesperson` text,
  `Salespax` text,
  `Year` double DEFAULT NULL,
  `Jan` double DEFAULT NULL,
  `Feb` double DEFAULT NULL,
  `Mar` double DEFAULT NULL,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` double DEFAULT NULL,
  `Nov` double DEFAULT NULL,
  `Dec` double DEFAULT NULL,
  `Total` double DEFAULT NULL,
  `SalesTeam` text,
  `row_bg` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rpt_revenue_spax (used_by 2 reports) =====
CREATE TABLE `rpt_revenue_spax` (
  `Department` text,
  `Salesperson` text,
  `Year` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `Jan` text,
  `Feb` text,
  `Mar` text,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` text,
  `Nov` text,
  `Dec` text,
  `Total` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rpt_sales_customer (used_by 2 reports) =====
CREATE TABLE `rpt_sales_customer` (
  `ID` text,
  `Customer` text,
  `Type` text,
  `category` text,
  `Year` double DEFAULT NULL,
  `Jan` text,
  `Feb` text,
  `Mar` text,
  `Apr` text,
  `May` text,
  `Jun` text,
  `Jul` text,
  `Aug` text,
  `Sep` text,
  `Oct` text,
  `Nov` text,
  `Dec` text,
  `Total` text,
  `salesperson` text,
  `user_id` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rpt_spend_all_x (used_by 2 reports) =====
CREATE TABLE `rpt_spend_all_x` (
  `ID` double DEFAULT NULL,
  `Partner` text,
  `Buyer` text,
  `Year` double DEFAULT NULL,
  `Jan` double DEFAULT NULL,
  `Feb` double DEFAULT NULL,
  `Mar` double DEFAULT NULL,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` double DEFAULT NULL,
  `Nov` double DEFAULT NULL,
  `Dec` double DEFAULT NULL,
  `Total` double DEFAULT NULL,
  `user_id` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbc_stockrider (used_by 1 reports) =====
CREATE TABLE `bbc_stockrider` (
  `month` bigint(20) DEFAULT NULL,
  `stock_rider` bigint(20) DEFAULT NULL,
  `datestamp` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbm_invoices_400 (used_by 1 reports) =====
CREATE TABLE `bbm_invoices_400` (
  `partner_id` double DEFAULT NULL,
  `customer` text,
  `date_invoice` text,
  `so` text,
  `invoice` text,
  `sales_type` text,
  `currency` text,
  `amount_untaxed` double DEFAULT NULL,
  `state` text,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbm_po_prices (used_by 1 reports) =====
CREATE TABLE `bbm_po_prices` (
  `item_id` double DEFAULT NULL,
  `Item` text,
  `SKU` text,
  `item_cost` double DEFAULT NULL,
  `item_cost_sgd` double DEFAULT NULL,
  `vendor` text,
  `po` text,
  `po_date` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbq_pay_1 (used_by 1 reports) =====
CREATE TABLE `bbq_pay_1` (
  `invoice` text,
  `customer` text,
  `invoice_date` text,
  `payment_date` text,
  `pay_term` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `salesperson` text,
  `partner_id` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `invoice_amount` double DEFAULT NULL,
  `state` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbq_pay_2 (used_by 1 reports) =====
CREATE TABLE `bbq_pay_2` (
  `invoice` text,
  `customer` text,
  `invoice_date` text,
  `payment_date` text,
  `pay_term` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `salesperson` text,
  `partner_id` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `invoice_amount` double DEFAULT NULL,
  `state` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbq_pay_3 (used_by 1 reports) =====
CREATE TABLE `bbq_pay_3` (
  `invoice` text,
  `customer` text,
  `invoice_date` text,
  `payment_date` text,
  `pay_term` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `salesperson` text,
  `partner_id` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `invoice_amount` double DEFAULT NULL,
  `state` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbq_pay_4 (used_by 1 reports) =====
CREATE TABLE `bbq_pay_4` (
  `invoice` text,
  `customer` text,
  `invoice_date` text,
  `payment_date` text,
  `pay_term` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `salesperson` text,
  `partner_id` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `invoice_amount` double DEFAULT NULL,
  `state` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbq_pay_5 (used_by 1 reports) =====
CREATE TABLE `bbq_pay_5` (
  `invoice` text,
  `customer` text,
  `invoice_date` text,
  `payment_date` text,
  `pay_term` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `salesperson` text,
  `partner_id` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `invoice_amount` double DEFAULT NULL,
  `state` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbq_pay_6 (used_by 1 reports) =====
CREATE TABLE `bbq_pay_6` (
  `invoice` text,
  `customer` text,
  `invoice_date` text,
  `payment_date` text,
  `pay_term` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `salesperson` text,
  `partner_id` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `invoice_amount` double DEFAULT NULL,
  `state` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbx_bi_cr (used_by 1 reports) =====
CREATE TABLE `bbx_bi_cr` (
  `No` bigint(20) DEFAULT NULL,
  `Report` text,
  `Issue` text,
  `Comments` text,
  `Status` text,
  `row_bg` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbx_odoo_cr (used_by 1 reports) =====
CREATE TABLE `bbx_odoo_cr` (
  `Batch` text,
  `No` bigint(20) DEFAULT NULL,
  `Area` text,
  `Issues` text,
  `Ref` text,
  `Status` text,
  `Comments` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_aging (used_by 1 reports) =====
CREATE TABLE `bbz_aging` (
  `partner_id` double DEFAULT NULL,
  `partner` text,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `total_due` double DEFAULT NULL,
  `within_credit` double DEFAULT NULL,
  `d30` double DEFAULT NULL,
  `d60` double DEFAULT NULL,
  `d90` double DEFAULT NULL,
  `d120` double DEFAULT NULL,
  `dall` double DEFAULT NULL,
  `others` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_cc_payments (used_by 1 reports) =====
CREATE TABLE `bbz_cc_payments` (
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `customer` text,
  `payment_date` text,
  `payment_ref` text,
  `paid_amount` double DEFAULT NULL,
  `cc_charge` double DEFAULT NULL,
  `cc_fee` double DEFAULT NULL,
  `month` bigint(20) DEFAULT NULL,
  `year` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_cso_customers (used_by 1 reports) =====
CREATE TABLE `bbz_cso_customers` (
  `id` double DEFAULT NULL,
  `email` text,
  `name` text,
  `mobile` text,
  `bill_addr1` text,
  `bill_country` text,
  `bill_pin` text,
  `active` text,
  `cod_flag` text,
  `lifetime_buy` double DEFAULT NULL,
  `first_buy` text,
  `last_buy` text,
  `order_cnt` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_display_sql (used_by 1 reports) =====
CREATE TABLE `bbz_display_sql` (
  `id` double DEFAULT NULL,
  `ref_id` double DEFAULT NULL,
  `level` double DEFAULT NULL,
  `rank` double DEFAULT NULL,
  `group` text,
  `report_name` text,
  `sql_table_name` text,
  `base_sql` text,
  `filters` text,
  `user_id` text,
  `after_where` text,
  `sort_order` text,
  `limit_row` text,
  `menu_icon` text,
  `access_level` double DEFAULT NULL,
  `active` text,
  `smart_search` text,
  `cols_right` text,
  `cols_center` text,
  `tool_tip` text,
  `tool_tip_col` text,
  `expand_collapse` text,
  `append_table` text,
  `link_status` text,
  `kpi_status` text,
  `row_num` text,
  `print_report` text,
  `email_status` text,
  `email_from` text,
  `email_to` text,
  `email_cc` text,
  `email_filter` text,
  `cols_width` text,
  `default_sql_old` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_dp_costs (used_by 1 reports) =====
CREATE TABLE `bbz_dp_costs` (
  `ID` double DEFAULT NULL,
  `location_id` double DEFAULT NULL,
  `Item` text,
  `Lot` text,
  `Permit` text,
  `Location` text,
  `Qty` double DEFAULT NULL,
  `Cost` double DEFAULT NULL,
  `Value` double DEFAULT NULL,
  `Move Date` text,
  `Time Stamp` text,
  `Warehouse` text,
  `df_avg_cost` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_dp_moves (used_by 1 reports) =====
CREATE TABLE `bbz_dp_moves` (
  `item_id` double DEFAULT NULL,
  `Item` text,
  `LW315` double DEFAULT NULL,
  `MAIN` double DEFAULT NULL,
  `Par Stock<br>(52 wk avg.)` double DEFAULT NULL,
  `Par Stock<br>(last 2 wk.)` double DEFAULT NULL,
  `DP Pull<br>(Qty)` double DEFAULT NULL,
  `DF Lots` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_invoices (used_by 1 reports) =====
CREATE TABLE `bbz_invoices` (
  `partner_id` double DEFAULT NULL,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `date_invoice` text,
  `number` text,
  `origin` text,
  `name` text,
  `user_id` double DEFAULT NULL,
  `payment_term_id` double DEFAULT NULL,
  `reconciled` text,
  `sales_type` text,
  `type` text,
  `account_id` double DEFAULT NULL,
  `currency` text,
  `amount_untaxed` double DEFAULT NULL,
  `amount_total` double DEFAULT NULL,
  `due` double DEFAULT NULL,
  `tax` double DEFAULT NULL,
  `warehouse_id` double DEFAULT NULL,
  `state` text,
  `iref` text,
  `commercial_partner_id` double DEFAULT NULL,
  `cust_group` text,
  `account_status` text,
  `credit_term` text,
  `datestamp` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_min_margin (used_by 1 reports) =====
CREATE TABLE `bbz_min_margin` (
  `product_tmp_id` double DEFAULT NULL,
  `item_id` double DEFAULT NULL,
  `Item` text,
  `category` text,
  `coo` text,
  `agency` double DEFAULT NULL,
  `fine_wine` double DEFAULT NULL,
  `list_price` double DEFAULT NULL,
  `duty_free_cost` double DEFAULT NULL,
  `duty_paid_cost` double DEFAULT NULL,
  `cost_plus_12_5` double DEFAULT NULL,
  `rsp_less_15` double DEFAULT NULL,
  `odoo_min_price` text,
  `LW315` double DEFAULT NULL,
  `MAIN` double DEFAULT NULL,
  `min_rsp_override` double DEFAULT NULL,
  `odoo_current_min_price` double DEFAULT NULL,
  `control_method` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_new_accounts (used_by 1 reports) =====
CREATE TABLE `bbz_new_accounts` (
  `partner_id` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `customer` text,
  `datestamp` text,
  `salesperson` text,
  `first_invoice_date` text,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `cust_group` text,
  `account_status` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_po (used_by 1 reports) =====
CREATE TABLE `bbz_po` (
  `date` text,
  `po` text,
  `partner_ref` text,
  `vendor_id` double DEFAULT NULL,
  `vendor` text,
  `country` text,
  `order_date` text,
  `delivery_date` text,
  `line_id` double DEFAULT NULL,
  `item_id` double DEFAULT NULL,
  `item_name` text,
  `curr` text,
  `unit_price` double DEFAULT NULL,
  `order_qty` double DEFAULT NULL,
  `recv_qty` double DEFAULT NULL,
  `price_subtotal` double DEFAULT NULL,
  `price_tax` double DEFAULT NULL,
  `price_total` double DEFAULT NULL,
  `po_status` text,
  `invoice_status` text,
  `name` text,
  `datestamp` text,
  `local_sgd` double DEFAULT NULL,
  `direct_sgd` double DEFAULT NULL,
  `rate` double DEFAULT NULL,
  `po_sgd` double DEFAULT NULL,
  `item_label` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_po_price_hist (used_by 1 reports) =====
CREATE TABLE `bbz_po_price_hist` (
  `Item` text,
  `SKU` text,
  `PO` text,
  `Vendor` text,
  `po_price` text,
  `row_bg` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_po_prices (used_by 1 reports) =====
CREATE TABLE `bbz_po_prices` (
  `item_id` double DEFAULT NULL,
  `item_name` text,
  `item_label` text,
  `local_po` text,
  `local_vendor` text,
  `local_curr` text,
  `local_price` double DEFAULT NULL,
  `direct_po` text,
  `direct_vendor` text,
  `direct_curr` text,
  `direct_price` double DEFAULT NULL,
  `local_rate` double DEFAULT NULL,
  `direct_rate` double DEFAULT NULL,
  `local_po_sgd` double DEFAULT NULL,
  `direct_po_sgd` double DEFAULT NULL,
  `po_price` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_rm_perf (used_by 1 reports) =====
CREATE TABLE `bbz_rm_perf` (
  `user_id` double DEFAULT NULL,
  `uid` text,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `sales` double DEFAULT NULL,
  `trade` double DEFAULT NULL,
  `corp` double DEFAULT NULL,
  `agency_wine` double DEFAULT NULL,
  `agency_spirit` double DEFAULT NULL,
  `om_wine` double DEFAULT NULL,
  `om_spirit` double DEFAULT NULL,
  `odd_end` double DEFAULT NULL,
  `water` double DEFAULT NULL,
  `gm` double DEFAULT NULL,
  `gp` double DEFAULT NULL,
  `profit_share` double DEFAULT NULL,
  `gross_ps` double DEFAULT NULL,
  `agency_addon` double DEFAULT NULL,
  `ps_loss` double DEFAULT NULL,
  `salesperson` text,
  `pcnt_trade` text,
  `pcnt_corp` text,
  `pcnt_agency_wine` text,
  `pcnt_agency_spirit` text,
  `pcnt_om_wine` text,
  `pcnt_om_spirit` text,
  `pcnt_odd_end` text,
  `pcnt_water` text,
  `pcnt_gm` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_rm_targets (used_by 1 reports) =====
CREATE TABLE `bbz_rm_targets` (
  `user_id` double DEFAULT NULL,
  `team` text,
  `salesperson` text,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `agency_wines` double DEFAULT NULL,
  `agency_spirits` double DEFAULT NULL,
  `teamsort` double DEFAULT NULL,
  `row_bg` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_sa_items_all (used_by 1 reports) =====
CREATE TABLE `bbz_sa_items_all` (
  `uid` text,
  `year` double DEFAULT NULL,
  `sa_id` text,
  `partner_id` text,
  `item_id` text,
  `item_name` text,
  `Item` text,
  `item_type` text,
  `category` text,
  `customer` text,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `cust_group` text,
  `credit_term` text,
  `account_balance` double DEFAULT NULL,
  `jan_qty` double DEFAULT NULL,
  `feb_qty` double DEFAULT NULL,
  `mar_qty` double DEFAULT NULL,
  `apr_qty` double DEFAULT NULL,
  `may_qty` double DEFAULT NULL,
  `jun_qty` double DEFAULT NULL,
  `jul_qty` double DEFAULT NULL,
  `aug_qty` double DEFAULT NULL,
  `sep_qty` double DEFAULT NULL,
  `oct_qty` double DEFAULT NULL,
  `nov_qty` double DEFAULT NULL,
  `dec_qty` double DEFAULT NULL,
  `total` double DEFAULT NULL,
  `jan_sales` double DEFAULT NULL,
  `feb_sales` double DEFAULT NULL,
  `mar_sales` double DEFAULT NULL,
  `apr_sales` double DEFAULT NULL,
  `may_sales` double DEFAULT NULL,
  `jun_sales` double DEFAULT NULL,
  `jul_sales` double DEFAULT NULL,
  `aug_sales` double DEFAULT NULL,
  `sep_sales` double DEFAULT NULL,
  `oct_sales` double DEFAULT NULL,
  `nov_sales` double DEFAULT NULL,
  `dec_sales` double DEFAULT NULL,
  `jan_tt` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_sa_items_sales (used_by 1 reports) =====
CREATE TABLE `bbz_sa_items_sales` (
  `sa_id` text,
  `partner_id` text,
  `item_id` text,
  `item_name` text,
  `Item` text,
  `item_type` text,
  `category` text,
  `customer` text,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `cust_group` text,
  `credit_term` text,
  `credit_limit` double DEFAULT NULL,
  `account_balance` double DEFAULT NULL,
  `Jan` double DEFAULT NULL,
  `Feb` double DEFAULT NULL,
  `Mar` double DEFAULT NULL,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` double DEFAULT NULL,
  `Nov` double DEFAULT NULL,
  `Dec` double DEFAULT NULL,
  `Total` double DEFAULT NULL,
  `year` bigint(20) DEFAULT NULL,
  `type` text,
  `datestamp` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_sal_items (used_by 1 reports) =====
CREATE TABLE `bbz_sal_items` (
  `Item` text,
  `Type` text,
  `Year` double DEFAULT NULL,
  `Jan` double DEFAULT NULL,
  `Feb` double DEFAULT NULL,
  `Mar` double DEFAULT NULL,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` double DEFAULT NULL,
  `Nov` double DEFAULT NULL,
  `Dec` double DEFAULT NULL,
  `Total` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_sal_items_sales (used_by 1 reports) =====
CREATE TABLE `bbz_sal_items_sales` (
  `Item` text,
  `Type` text,
  `Year` double DEFAULT NULL,
  `Jan` double DEFAULT NULL,
  `Feb` double DEFAULT NULL,
  `Mar` double DEFAULT NULL,
  `Apr` double DEFAULT NULL,
  `May` double DEFAULT NULL,
  `Jun` double DEFAULT NULL,
  `Jul` double DEFAULT NULL,
  `Aug` double DEFAULT NULL,
  `Sep` double DEFAULT NULL,
  `Oct` double DEFAULT NULL,
  `Nov` double DEFAULT NULL,
  `Dec` double DEFAULT NULL,
  `Total` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_sales (used_by 1 reports) =====
CREATE TABLE `bbz_sales` (
  `origin` text,
  `partner_id` bigint(20) DEFAULT NULL,
  `customer` text,
  `cust_group` text,
  `suser_id_so` bigint(20) DEFAULT NULL,
  `salesperson_so` text,
  `suser_id` bigint(20) DEFAULT NULL,
  `salesperson` text,
  `created_by` text,
  `date` text,
  `number` text,
  `name` text,
  `list_price` double DEFAULT NULL,
  `invoice_id` bigint(20) DEFAULT NULL,
  `move_id` bigint(20) DEFAULT NULL,
  `product_id` bigint(20) DEFAULT NULL,
  `qty` bigint(20) DEFAULT NULL,
  `sale_amt` double DEFAULT NULL,
  `cost_of_sale` double DEFAULT NULL,
  `profit` double DEFAULT NULL,
  `gross_profit_percent` double DEFAULT NULL,
  `unit_sell_price` double DEFAULT NULL,
  `unit_cost_price` double DEFAULT NULL,
  `disc` double DEFAULT NULL,
  `dpcnt` double DEFAULT NULL,
  `below_20` double DEFAULT NULL,
  `below_30` double DEFAULT NULL,
  `above_50` double DEFAULT NULL,
  `year` text,
  `month` text,
  `datestamp` text,
  `timestamp` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== bbz_sponsorships (used_by 1 reports) =====
CREATE TABLE `bbz_sponsorships` (
  `id` double DEFAULT NULL,
  `partner_id` double DEFAULT NULL,
  `origin` text,
  `sales_type` text,
  `mwcc` text,
  `invoice` text,
  `invoice_type` text,
  `state` text,
  `invoice_date` text,
  `user_id` double DEFAULT NULL,
  `salesperson` text,
  `unit_price` double DEFAULT NULL,
  `sale_price_doc` double DEFAULT NULL,
  `sale_price` double DEFAULT NULL,
  `customer` text,
  `account_id` double DEFAULT NULL,
  `revenue_type` text,
  `product_id` double DEFAULT NULL,
  `item` text,
  `rsp` double DEFAULT NULL,
  `quantity` double DEFAULT NULL,
  `invoice_id` double DEFAULT NULL,
  `warehouse` text,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL,
  `commercial_partner_id` double DEFAULT NULL,
  `item_label` text,
  `sap_cogs` double DEFAULT NULL,
  `df_cogs` double DEFAULT NULL,
  `bm_cogs` double DEFAULT NULL,
  `cogs_amt` double DEFAULT NULL,
  `odoo_cogs` double DEFAULT NULL,
  `unit_cogs` double DEFAULT NULL,
  `gp` double DEFAULT NULL,
  `deduction` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== cso_attr_extn (used_by 1 reports) =====
CREATE TABLE `cso_attr_extn` (
  `item_id` bigint(20) DEFAULT NULL,
  `item_name` text,
  `sub_category_1` bigint(20) DEFAULT NULL,
  `sub_category_2` bigint(20) DEFAULT NULL,
  `wedding` text,
  `private` text,
  `festive` text,
  `congrats` text,
  `housewarm` text,
  `thankyou` text,
  `bday_anni` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== cso_config (used_by 1 reports) =====
CREATE TABLE `cso_config` (
  `id` double DEFAULT NULL,
  `section` text,
  `label` text,
  `value` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== cso_headers (used_by 1 reports) =====
CREATE TABLE `cso_headers` (
  `id` double DEFAULT NULL,
  `customer_id` bigint(20) DEFAULT NULL,
  `coupon_code` double DEFAULT NULL,
  `order_number` text,
  `order_date` text,
  `bill_name` text,
  `bill_contact1` text,
  `amount_subtotal` double DEFAULT NULL,
  `amount_delivery` double DEFAULT NULL,
  `amount_discounted` double DEFAULT NULL,
  `amount_total` double DEFAULT NULL,
  `state` text,
  `payment_method` text,
  `ship_name` text,
  `ship_addr` text,
  `ship_contact1` text,
  `delivery_comments` text,
  `payment_status` text,
  `ship_self` text,
  `promo_code` text,
  `line_items` double DEFAULT NULL,
  `sub_total` double DEFAULT NULL,
  `email` text,
  `name` text,
  `charge_amount` text,
  `charge_status` text,
  `row_bg` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== cso_item_notes (used_by 1 reports) =====
CREATE TABLE `cso_item_notes` (
  `item_id` bigint(20) DEFAULT NULL,
  `item_name` text,
  `notes` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== cso_items (used_by 1 reports) =====
CREATE TABLE `cso_items` (
  `item_id` double DEFAULT NULL,
  `item_name` text,
  `online_name` text,
  `offer_price` text,
  `on_offer` text,
  `offer_till` text,
  `item_group` text,
  `vintage` text,
  `ratings` text,
  `maturity` text,
  `wine_type` text,
  `region` text,
  `country` text,
  `appellation` text,
  `cso_active` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== cso_lines (used_by 1 reports) =====
CREATE TABLE `cso_lines` (
  `order_id` bigint(20) DEFAULT NULL,
  `item_id` bigint(20) DEFAULT NULL,
  `qty` bigint(20) DEFAULT NULL,
  `unit_price` double DEFAULT NULL,
  `price_line_total` double DEFAULT NULL,
  `item_name` text,
  `order_number` text,
  `line_total` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== cso_newsletter (used_by 1 reports) =====
CREATE TABLE `cso_newsletter` (
  `id` double DEFAULT NULL,
  `email` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== cso_orders (used_by 1 reports) =====
CREATE TABLE `cso_orders` (
  `item_id` bigint(20) DEFAULT NULL,
  `customer_id` bigint(20) DEFAULT NULL,
  `id` double DEFAULT NULL,
  `order_number` text,
  `order_date` text,
  `warehouse_id` double DEFAULT NULL,
  `user_id` double DEFAULT NULL,
  `amount_subtotal` double DEFAULT NULL,
  `amount_delivery` double DEFAULT NULL,
  `amount_discounted` double DEFAULT NULL,
  `amount_total` double DEFAULT NULL,
  `amount_paid` double DEFAULT NULL,
  `payment_method` text,
  `self_collect` text,
  `ship_name` text,
  `ship_addr` text,
  `ship_city` text,
  `ship_pin` text,
  `ship_country` text,
  `ship_contact1` text,
  `ship_contact2` text,
  `bill_name` text,
  `bill_addr` text,
  `bill_city` text,
  `bill_pin` text,
  `bill_country` text,
  `bill_contact1` text,
  `bill_contact2` text,
  `qty` bigint(20) DEFAULT NULL,
  `unit_price` double DEFAULT NULL,
  `nett_price` double DEFAULT NULL,
  `price_line_total` double DEFAULT NULL,
  `unit_price_delivery` double DEFAULT NULL,
  `acct_gateway` text,
  `cust_login` text,
  `item_name` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== fin_customer_ext (used_by 1 reports) =====
CREATE TABLE `fin_customer_ext` (
  `id` double DEFAULT NULL,
  `Customer` text,
  `Salesperson` text,
  `Department` text,
  `Status` text,
  `Balance` double DEFAULT NULL,
  `CreditTerm` text,
  `credit_limit` double DEFAULT NULL,
  `Channel` text,
  `Group` text,
  `Segment` text,
  `Specialty` text,
  `Affiliation` text,
  `Affiliation_2` text,
  `Outlet` text,
  `Type` text,
  `Grading` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rm_leads_summary (used_by 1 reports) =====
CREATE TABLE `rm_leads_summary` (
  `user_id` bigint(20) DEFAULT NULL,
  `uuid` text,
  `total` double DEFAULT NULL,
  `month` bigint(20) DEFAULT NULL,
  `year` bigint(20) DEFAULT NULL,
  `trade` double DEFAULT NULL,
  `export` double DEFAULT NULL,
  `non_trade` double DEFAULT NULL,
  `name` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ===== rpt_invoices_oe (used_by 1 reports) =====
CREATE TABLE `rpt_invoices_oe` (
  `user_id` double DEFAULT NULL,
  `Salesperson` text,
  `Customer` text,
  `Invoice` text,
  `Date` text,
  `Item` text,
  `Qty` double DEFAULT NULL,
  `Unit Price` text,
  `Invoice Gross Sales` text,
  `month` double DEFAULT NULL,
  `year` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

