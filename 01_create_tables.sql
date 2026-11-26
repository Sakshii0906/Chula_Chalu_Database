SQL> SELECT DBMS_METADATA.GET_DDL('TABLE', TABLE_NAME)
  2  FROM USER_TABLES
  3  ORDER BY TABLE_NAME;
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."ADMIN"                                                                                                                                                                      
   (	"ADMIN_ID" VARCHAR2(10),                                                                                                                                                                           
	"USER_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                                
	 PRIMARY KEY ("ADMIN_ID")                                                                                                                                                                              
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 UNIQUE ("USER_ID")                                                                                                                                                                                    
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("USER_ID")                                                                                                                                                                               
	  REFERENCES "CHULA_APP"."USER" ("USER_ID") ENABLE                                                                                                                                                     
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."AREA"                                                                                                                                                                       
   (	"AREA_ID" VARCHAR2(10),                                                                                                                                                                            
	"AREA_NAME" VARCHAR2(50) NOT NULL ENABLE,                                                                                                                                                              
	 PRIMARY KEY ("AREA_ID")                                                                                                                                                                               
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 UNIQUE ("AREA_NAME")                                                                                                                                                                                  
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE                                                                                                                                                                            
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."CART"                                                                                                                                                                       
   (	"CART_ID" VARCHAR2(10),                                                                                                                                                                            
	"CUSTOMER_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                            
	"ADDED_AT" DATE DEFAULT SYSDATE,                                                                                                                                                                       
	 PRIMARY KEY ("CART_ID")                                                                                                                                                                               
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("CUSTOMER_ID")                                                                                                                                                                           
	  REFERENCES "CHULA_APP"."CUSTOMER" ("CUSTOMER_ID") ENABLE                                                                                                                                             
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."CART_ITEM"                                                                                                                                                                  
   (	"CART_ITEM_ID" VARCHAR2(10),                                                                                                                                                                       
	"CART_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                                
	"MENU_ITEM_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                           
	"QUANTITY" NUMBER NOT NULL ENABLE,                                                                                                                                                                     
	 CHECK (Quantity > 0) ENABLE,                                                                                                                                                                          
	 PRIMARY KEY ("CART_ITEM_ID")                                                                                                                                                                          
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("CART_ID")                                                                                                                                                                               
	  REFERENCES "CHULA_APP"."CART" ("CART_ID") ENABLE,                                                                                                                                                    
	 FOREIGN KEY ("MENU_ITEM_ID")                                                                                                                                                                          
	  REFERENCES "CHULA_APP"."MENU_ITEM" ("MENU_ITEM_ID") ENABLE                                                                                                                                           
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."CUSTOMER"                                                                                                                                                                   
   (	"CUSTOMER_ID" VARCHAR2(10),                                                                                                                                                                        
	"USER_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                                
	"LOYALTY_POINTS" NUMBER DEFAULT 0,                                                                                                                                                                     
	"DOB" DATE,                                                                                                                                                                                            
	 PRIMARY KEY ("CUSTOMER_ID")                                                                                                                                                                           
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 UNIQUE ("USER_ID")                                                                                                                                                                                    
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("USER_ID")                                                                                                                                                                               
	  REFERENCES "CHULA_APP"."USER" ("USER_ID") ENABLE                                                                                                                                                     
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."DELIVERY_PERSON"                                                                                                                                                            
   (	"PERSON_ID" VARCHAR2(10),                                                                                                                                                                          
	"USER_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                                
	"LICENSE_NO" VARCHAR2(30),                                                                                                                                                                             
	"IS_AVAILABLE" VARCHAR2(3) DEFAULT 'Yes',                                                                                                                                                              
	"CURRENT_LOCATION" VARCHAR2(100),                                                                                                                                                                      
	"VEHICLE_TYPE" VARCHAR2(30),                                                                                                                                                                           
	 CHECK (Is_Available IN ('Yes', 'No')) ENABLE,                                                                                                                                                         
	 PRIMARY KEY ("PERSON_ID")                                                                                                                                                                             
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 UNIQUE ("USER_ID")                                                                                                                                                                                    
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 UNIQUE ("LICENSE_NO")                                                                                                                                                                                 
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("USER_ID")                                                                                                                                                                               
	  REFERENCES "CHULA_APP"."USER" ("USER_ID") ENABLE                                                                                                                                                     
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."MENU_ITEM"                                                                                                                                                                  
   (	"MENU_ITEM_ID" VARCHAR2(10),                                                                                                                                                                       
	"RESTAURANT_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                          
	"NAME" VARCHAR2(100) NOT NULL ENABLE,                                                                                                                                                                  
	"PRICE" NUMBER(10,2) NOT NULL ENABLE,                                                                                                                                                                  
	"CATEGORY" VARCHAR2(50),                                                                                                                                                                               
	"DESCRIPTION" VARCHAR2(300),                                                                                                                                                                           
	"IMAGE" VARCHAR2(255),                                                                                                                                                                                 
	"IS_AVAILABLE" VARCHAR2(3) DEFAULT 'Yes',                                                                                                                                                              
	 CHECK (Price >= 0) ENABLE,                                                                                                                                                                            
	 CHECK (Is_Available IN ('Yes', 'No')) ENABLE,                                                                                                                                                         
	 PRIMARY KEY ("MENU_ITEM_ID")                                                                                                                                                                          
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("RESTAURANT_ID")                                                                                                                                                                         
	  REFERENCES "CHULA_APP"."RESTAURANT" ("RESTAURANT_ID") ENABLE                                                                                                                                         
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."NOTIFICATION"                                                                                                                                                               
   (	"NOTIFICATION_ID" VARCHAR2(10),                                                                                                                                                                    
	"USER_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                                
	"TYPE" VARCHAR2(50),                                                                                                                                                                                   
	"MESSAGE" VARCHAR2(500),                                                                                                                                                                               
	"IS_READ" VARCHAR2(3) DEFAULT 'No',                                                                                                                                                                    
	"CREATED_AT" DATE DEFAULT SYSDATE,                                                                                                                                                                     
	 CHECK (Is_Read IN ('Yes', 'No')) ENABLE,                                                                                                                                                              
	 PRIMARY KEY ("NOTIFICATION_ID")                                                                                                                                                                       
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("USER_ID")                                                                                                                                                                               
	  REFERENCES "CHULA_APP"."USER" ("USER_ID") ENABLE                                                                                                                                                     
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."ORDERS"                                                                                                                                                                     
   (	"ORDER_ID" VARCHAR2(10),                                                                                                                                                                           
	"CUSTOMER_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                            
	"ORDER_TYPE" VARCHAR2(30),                                                                                                                                                                             
	"ORDER_DATE" DATE DEFAULT SYSDATE,                                                                                                                                                                     
	"UPDATED_AT" DATE,                                                                                                                                                                                     
	"STATUS" VARCHAR2(30),                                                                                                                                                                                 
	"DELIVERY_ADDRESS" VARCHAR2(200),                                                                                                                                                                      
	"TOTAL_AMT" NUMBER(10,2) NOT NULL ENABLE,                                                                                                                                                              
	 CHECK (Total_Amt >= 0) ENABLE,                                                                                                                                                                        
	 PRIMARY KEY ("ORDER_ID")                                                                                                                                                                              
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("CUSTOMER_ID")                                                                                                                                                                           
	  REFERENCES "CHULA_APP"."CUSTOMER" ("CUSTOMER_ID") ENABLE                                                                                                                                             
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."ORDER_ITEM"                                                                                                                                                                 
   (	"ORDER_ITEM_ID" VARCHAR2(10),                                                                                                                                                                      
	"RESTAURANT_ORDER_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                    
	"MENU_ITEM_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                           
	"QUANTITY" NUMBER NOT NULL ENABLE,                                                                                                                                                                     
	"UNIT_PRICE" NUMBER(10,2) NOT NULL ENABLE,                                                                                                                                                             
	 CHECK (Quantity > 0) ENABLE,                                                                                                                                                                          
	 CHECK (Unit_Price >= 0) ENABLE,                                                                                                                                                                       
	 PRIMARY KEY ("ORDER_ITEM_ID")                                                                                                                                                                         
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("RESTAURANT_ORDER_ID")                                                                                                                                                                   
	  REFERENCES "CHULA_APP"."RESTAURANT_ORDER" ("RESTAURANT_ORDER_ID") ENABLE,                                                                                                                            
	 FOREIGN KEY ("MENU_ITEM_ID")                                                                                                                                                                          
	  REFERENCES "CHULA_APP"."MENU_ITEM" ("MENU_ITEM_ID") ENABLE                                                                                                                                           
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."ORDER_STATUS_HISTORY"                                                                                                                                                       
   (	"HISTORY_ID" VARCHAR2(10),                                                                                                                                                                         
	"RESTAURANT_ORDER_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                    
	"STATUS" VARCHAR2(30),                                                                                                                                                                                 
	"CHANGED_AT" DATE DEFAULT SYSDATE,                                                                                                                                                                     
	"NOTES" VARCHAR2(500),                                                                                                                                                                                 
	 PRIMARY KEY ("HISTORY_ID")                                                                                                                                                                            
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("RESTAURANT_ORDER_ID")                                                                                                                                                                   
	  REFERENCES "CHULA_APP"."RESTAURANT_ORDER" ("RESTAURANT_ORDER_ID") ENABLE                                                                                                                             
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."OWNER_DETAILS"                                                                                                                                                              
   (	"OWNER_ID" VARCHAR2(10),                                                                                                                                                                           
	"O_NAME" VARCHAR2(100) NOT NULL ENABLE,                                                                                                                                                                
	 PRIMARY KEY ("OWNER_ID")                                                                                                                                                                              
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("OWNER_ID")                                                                                                                                                                              
	  REFERENCES "CHULA_APP"."USER" ("USER_ID") ENABLE                                                                                                                                                     
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."PAYMENT"                                                                                                                                                                    
   (	"PAYMENT_ID" VARCHAR2(10),                                                                                                                                                                         
	"ORDER_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                               
	"AMOUNT" NUMBER(10,2) NOT NULL ENABLE,                                                                                                                                                                 
	"PAYMENT_STATUS" VARCHAR2(30),                                                                                                                                                                         
	"PAYMENT_DATE" DATE,                                                                                                                                                                                   
	"PAYMENT_METHOD" VARCHAR2(30),                                                                                                                                                                         
	"TRANSACTION_ID" VARCHAR2(50),                                                                                                                                                                         
	 CHECK (Amount >= 0) ENABLE,                                                                                                                                                                           
	 PRIMARY KEY ("PAYMENT_ID")                                                                                                                                                                            
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 UNIQUE ("ORDER_ID")                                                                                                                                                                                   
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 UNIQUE ("TRANSACTION_ID")                                                                                                                                                                             
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("ORDER_ID")                                                                                                                                                                              
	  REFERENCES "CHULA_APP"."ORDERS" ("ORDER_ID") ENABLE                                                                                                                                                  
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."RESTAURANT"                                                                                                                                                                 
   (	"RESTAURANT_ID" VARCHAR2(10),                                                                                                                                                                      
	"OWNER_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                               
	"NAME" VARCHAR2(100) NOT NULL ENABLE,                                                                                                                                                                  
	"ADDRESS" VARCHAR2(200),                                                                                                                                                                               
	"DESCRIPTION" VARCHAR2(300),                                                                                                                                                                           
	"AREA_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                                
	"CUISINE_TYPE" VARCHAR2(50),                                                                                                                                                                           
	"PHONE_NUMBER" VARCHAR2(15),                                                                                                                                                                           
	"OPENING_TIME" VARCHAR2(10),                                                                                                                                                                           
	"CLOSING_TIME" VARCHAR2(10),                                                                                                                                                                           
	"IS_ACTIVE" VARCHAR2(3) DEFAULT 'Yes',                                                                                                                                                                 
	 CHECK (Is_Active IN ('Yes', 'No')) ENABLE,                                                                                                                                                            
	 PRIMARY KEY ("RESTAURANT_ID")                                                                                                                                                                         
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("AREA_ID")                                                                                                                                                                               
	  REFERENCES "CHULA_APP"."AREA" ("AREA_ID") ENABLE,                                                                                                                                                    
	 CONSTRAINT "FK_REST_OWNER" FOREIGN KEY ("OWNER_ID")                                                                                                                                                   
	  REFERENCES "CHULA_APP"."OWNER_DETAILS" ("OWNER_ID") ENABLE                                                                                                                                           
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."RESTAURANT_ORDER"                                                                                                                                                           
   (	"RESTAURANT_ORDER_ID" VARCHAR2(10),                                                                                                                                                                
	"ORDER_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                               
	"RESTAURANT_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                          
	"DELIVERY_PARTNER_ID" VARCHAR2(10),                                                                                                                                                                    
	"STATUS" VARCHAR2(30),                                                                                                                                                                                 
	"DELIVERY_FEE" NUMBER(10,2) DEFAULT 0,                                                                                                                                                                 
	 CHECK (Delivery_Fee >= 0) ENABLE,                                                                                                                                                                     
	 PRIMARY KEY ("RESTAURANT_ORDER_ID")                                                                                                                                                                   
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 UNIQUE ("ORDER_ID", "RESTAURANT_ID")                                                                                                                                                                  
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("ORDER_ID")                                                                                                                                                                              
	  REFERENCES "CHULA_APP"."ORDERS" ("ORDER_ID") ENABLE,                                                                                                                                                 
	 FOREIGN KEY ("RESTAURANT_ID")                                                                                                                                                                         
	  REFERENCES "CHULA_APP"."RESTAURANT" ("RESTAURANT_ID") ENABLE,                                                                                                                                        
	 FOREIGN KEY ("DELIVERY_PARTNER_ID")                                                                                                                                                                   
	  REFERENCES "CHULA_APP"."DELIVERY_PERSON" ("PERSON_ID") ENABLE                                                                                                                                        
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."REVIEW"                                                                                                                                                                     
   (	"REVIEW_ID" VARCHAR2(10),                                                                                                                                                                          
	"RESTAURANT_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                          
	"CUSTOMER_ID" VARCHAR2(10) NOT NULL ENABLE,                                                                                                                                                            
	"RATING" NUMBER(1,0),                                                                                                                                                                                  
	"COMMENT" VARCHAR2(500),                                                                                                                                                                               
	"REVIEW_DATE" DATE DEFAULT SYSDATE,                                                                                                                                                                    
	 CHECK (Rating BETWEEN 1 AND 5) ENABLE,                                                                                                                                                                
	 PRIMARY KEY ("REVIEW_ID")                                                                                                                                                                             
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 FOREIGN KEY ("RESTAURANT_ID")                                                                                                                                                                         
	  REFERENCES "CHULA_APP"."RESTAURANT" ("RESTAURANT_ID") ENABLE,                                                                                                                                        
	 FOREIGN KEY ("CUSTOMER_ID")                                                                                                                                                                           
	  REFERENCES "CHULA_APP"."CUSTOMER" ("CUSTOMER_ID") ENABLE                                                                                                                                             
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
                                                                                                                                                                                                        
  CREATE TABLE "CHULA_APP"."USER"                                                                                                                                                                       
   (	"USER_ID" VARCHAR2(10),                                                                                                                                                                            
	"USERNAME" VARCHAR2(50) NOT NULL ENABLE,                                                                                                                                                               
	"EMAIL" VARCHAR2(100) NOT NULL ENABLE,                                                                                                                                                                 
	"PASSWORD" VARCHAR2(255) NOT NULL ENABLE,                                                                                                                                                              
	"PHONE" VARCHAR2(15),                                                                                                                                                                                  
	"ADDRESS" VARCHAR2(200),                                                                                                                                                                               
	"CREATED_AT" DATE DEFAULT SYSDATE,                                                                                                                                                                     
	"IS_ACTIVE" VARCHAR2(3) DEFAULT 'Yes',                                                                                                                                                                 
	 CHECK (Is_Active IN ('Yes', 'No')) ENABLE,                                                                                                                                                            
	 PRIMARY KEY ("USER_ID")                                                                                                                                                                               
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 UNIQUE ("USERNAME")                                                                                                                                                                                   
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE,                                                                                                                                                                           
	 UNIQUE ("EMAIL")                                                                                                                                                                                      
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"  ENABLE                                                                                                                                                                            
   ) SEGMENT CREATION IMMEDIATE                                                                                                                                                                         
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255                                                                                                                                                         
 NOCOMPRESS LOGGING                                                                                                                                                                                     
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645                                                                                                                                 
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1                                                                                                                                                           
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)                                                                                                                                     
  TABLESPACE "USERS"                                                                                                                                                                                    
                                                                                                                                                                                                        
SQL> 
SQL> SPOOL OFF
