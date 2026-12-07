Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635510;
	b=M+iB3K3cL5pCgCKbEhoiooSNhbCAx4h8eEmn0Ue+XmK2IxCq4LbN8xlGg1FnFy35U2Jv
	 wrRdWUt8ggZY9exjPwVvfUQWsz1CvzB8SKhK1bF0cYb/FoCU851B1VLpUC0BA1BIuDQOC
	 E5SYjT1jup/aMvmVTiZIy5InLhpgiO60FzwRB8SDldxvIfi7HBLGau2+LeHybRUhVBZJB
	 qF9l10rDyC6HfH8J99uzF5xOYYZXD1b4LlIJq/sarzG9bMrirat2fK84mbVuFPDTFETTX
	 0hPhQUpx7hjR8Upo5uBktFKauoUwHWUkX+PX9N5ZZWp7rhwOD2N2UcIvXJj1u6rc2fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=z76wh9tU8DjR23Yfgeb3+h7ONDaQnR56y70KsS10H2k=;
	b=3OGv4DopoRpU6OgYvOWjmsTeno/Zh0CUIVJS65UoMObNpAlgmLfsI5OlW1ALuy3b3K2j
	 LP+IXbaWm6nW187rUdUfkqna63fFv6JFz/sALmzOG18BbM3wBeEtfH9jVtmZ9Gqr5G183
	 xopoJoe0TkPoIjUHk3SWAxKxcrTrjzIdGorJr4KIH3VzcBy5xvhZJotbDyIcWEmuGzkre
	 unfWMmlnVJ7A7W6DcoqAmJnuuRP2Ag5uwJxu5Yo9R8OveeDqKlYtXL3q47+rGpafc1KJ4
	 Ld7Y7QCbpZCcaUY6RERCJqv3QQXhCj7Q8W7dkVCDlg/Gc+1+PxoNqStkv8NaW95/rcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=DjMR6xR2;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666E4606A6B4
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 666E4606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=DjMR6xR2
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so22012185e9.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796635509; x=1797240309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z76wh9tU8DjR23Yfgeb3+h7ONDaQnR56y70KsS10H2k=;
        b=DjMR6xR2J1Jjeb+wfwhHODyeMXytD2UzmxSL31i/WNQxLXSSmHeH/I5KhndZkKt/Td
         7JJChJq6sCD0peWyNT5V0ZXR3I/AK1lFwI0sZhWhYNpop5d4t+SiaPpg55Ind0VlqFcY
         2BSuXlu8mFAy251Nl8j/V5L5rK5alZ6D7X87/GTNZacBIzzm5/szkahYvVUvLiImATXV
         Vxcl6L6OosB05cGQ9Od+2iNLGBWnwjTWWtTWpmhLiyVqJWaiT/UJ+Nlf8wKqRBZ9fS5Y
         xl2XWmZd5ms266m8vvUtXtD9q/42Mpulc8Oo38CWV2T6W+V7qcgluW4lkitaQst10QpE
         KKVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635509; x=1797240309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z76wh9tU8DjR23Yfgeb3+h7ONDaQnR56y70KsS10H2k=;
        b=h6IttovdbtAa/J11VWRecJ/QYRJpQ32JOu4jPkFtTwfzGmjlFhNNH3dar6rGmbYSLa
         /VZB5Jrlk6khCskOClupGJzyufeisI4gfu/Uowlf2DEQXvkNrF4kRSviBTS2A08jOmGV
         dRZbmqbzBejqb06t7GMrVlv3VywyHKFPUDmlmHa7/e6Mh/FaJ0mcPoqrhOIio10x4QWh
         gQnj01WnxR1UPiPJKS9DFfSUb7Q3oOTUBWSvWV2JTlYr5jF689dQliUsqBT67Fqtha5U
         AiUVubJ1P7N5zGCY6XvKI7uswWgnHIlzlwCYAQyZdD7nnRDtFV80SlhFpUPePbUlnf1p
         9CeA==
X-Forwarded-Encrypted: i=1; AL+hErEsKX6iblF3+lhXXqH3o758y+ootwyV1z4SWDygHOCqNxpAWcXsJsES/xl63rtbEvOqkcAZRiiMIFWe@vger.kernel.org
X-Gm-Message-State: APuU4Z8ronqRSwgn5DIeK6azK2HD3SYLJcx9lFUxsc6p/wwjha2Q3yXL
	fN72S6QvaRSWsfyaAVxumQuyPccQu+pjynZWsN5qS3TcsOUawR1npxWTkzmQo/HHDnw=
X-Gm-Gg: AZFdTZfolBAv+8vns8pWPJ1NXkqvUoP2YnoJGaKxHJQz+IpEFCcHvfyanJrFlHUvaAo
	kblzPsHk8D69Ay6l0oOaPTk9z05ZmBuUZtYOEyWkM2RfYroR/A3Q+pd5yufZY0jTpLW5KhXTZ9z
	mq2v62XgMIr7lM+JskF9bBckffLVa/GLKc8xKIPCT89vutD9bImVz5YQUp4vbSuesahoZGuAXIV
	8naFEFxpTThhtKcUDE0ClfFZsEWSPI1fwHQR+O5JNT6uqEePc+GtaV9XLjfupmIlR5QpQGLTq60
	9zcx4ekjOZ7s8W3M8ySmbKDjxRE/RLfNLszG+oYzVUzG9BdIO6BJ4zTu4X0N1SIbAkH83pOXvGD
	wi4bjMeRIjk6Lg/SzaDj7LyS2nUxhSdlRdMQubQ+eK34KWaK6IFqDGwztXsZMFvOsyiOyMaiDzt
	YUbOPAq8PZ33T/CmisP+UQek0PDYJKWWHXKRFOCeeVi/c1qPDFpq1ILWGoJ0gPVbUj+H7kYFOab
	LVm/8s9A2xmLHqemEbzOCIyFMLo93igQRpBLmLfxJ0hXPaiAXXcMMrcrAJI0T7iczHfwJjOkhj+
	azI7kVL+BByuYrY2wYbcECppXAwINcM6MnrLlD5p8h1/kQTttICP4FpcUICxGldOPnE/ygTcQcx
	MIcwp3b5Q
X-Received: by 2002:a05:600c:3544:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bbeb8bf416mr198161905e9.5.1796635508935;
        Mon, 07 Dec 2026 01:25:08 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm647058565e9.11.2026.12.07.01.25.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:25:08 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 07 Dec 2026 13:24:46 +0400
Subject: [PATCH v2 2/3] power: supply: core: Read the charging temperature
 range and alert settings
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-battery-charge-temp-range-v2-2-63894c48af54@flipper.net>
References: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
In-Reply-To: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5169; i=alchark@flipper.net;
 h=from:subject:message-id; bh=gqIVS6DLTChLUG3ELm3xQvMzAYpVKKq+pHvHTWS0bkQ=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWSLVRdda5gqye+Qsjz7SeAbM3Nlq2s3/gpeiGn7XrMxf
 KrbBruAjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKZ62XRGht7MgKV3Cr99VPb/cmD6rL3bj/Iu4el2SX0bwvez9+8ZhwCGv1KbBHn
 21dhbaBVe+v0xb+PRz91Su+bahJy88Spt3bWlR9gB
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Read charge-range-celsius into new temp_charge_min and temp_charge_max
fields, falling back to the operating range when it is absent, so that
a charger can stop charging outside a narrower range while the battery
stays in use. Read the alert-*-temp-charge-* properties into the
existing alert_*_temp_charge_* fields, which no firmware description
could set before, and document them as applying between the alert and
charging limits.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/power/supply/power_supply_core.c | 16 ++++++++++++++++
 include/linux/power_supply.h             | 16 ++++++++++++----
 2 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 0ef0758f2117..c4d827eab596 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -853,6 +853,14 @@ int power_supply_get_battery_info(struct power_supply *psy,
 			     &info->constant_charge_voltage_max_uv);
 	fwnode_property_read_u32(fwnode, "factory-internal-resistance-micro-ohms",
 			     &info->factory_internal_resistance_uohm);
+	fwnode_property_read_u32(fwnode, "alert-low-temp-charge-current-microamp",
+			     &info->alert_low_temp_charge_current_ua);
+	fwnode_property_read_u32(fwnode, "alert-low-temp-charge-voltage-microvolt",
+			     &info->alert_low_temp_charge_voltage_uv);
+	fwnode_property_read_u32(fwnode, "alert-high-temp-charge-current-microamp",
+			     &info->alert_high_temp_charge_current_ua);
+	fwnode_property_read_u32(fwnode, "alert-high-temp-charge-voltage-microvolt",
+			     &info->alert_high_temp_charge_voltage_uv);
 
 	if (!fwnode_property_read_u32_array(fwnode, "ambient-celsius",
 					    min_max, ARRAY_SIZE(min_max))) {
@@ -869,6 +877,14 @@ int power_supply_get_battery_info(struct power_supply *psy,
 		info->temp_min = min_max[0];
 		info->temp_max = min_max[1];
 	}
+	if (!fwnode_property_read_u32_array(fwnode, "charge-range-celsius",
+					    min_max, ARRAY_SIZE(min_max))) {
+		info->temp_charge_min = min_max[0];
+		info->temp_charge_max = min_max[1];
+	} else {
+		info->temp_charge_min = info->temp_min;
+		info->temp_charge_max = info->temp_max;
+	}
 
 	len = fwnode_property_count_u32(fwnode, "ocv-capacity-celsius");
 	if (len < 0 && len != -EINVAL) {
diff --git a/include/linux/power_supply.h b/include/linux/power_supply.h
index 254a1c4101cd..5f5b147e377b 100644
--- a/include/linux/power_supply.h
+++ b/include/linux/power_supply.h
@@ -571,15 +571,15 @@ struct power_supply_maintenance_charge_table {
  *   maintenance_charge.
  * @alert_low_temp_charge_current_ua: The charging current to use if the battery
  *   enters low alert temperature, i.e. if the internal temperature is between
- *   temp_alert_min and temp_min. No matter the charging phase, this
+ *   temp_charge_min and temp_alert_min. No matter the charging phase, this
  *   and alert_high_temp_charge_voltage_uv will be applied.
  * @alert_low_temp_charge_voltage_uv: Same as alert_low_temp_charge_current_ua,
  *   but for the charging voltage.
  * @alert_high_temp_charge_current_ua: The charging current to use if the
  *   battery enters high alert temperature, i.e. if the internal temperature is
- *   between temp_alert_max and temp_max. No matter the charging phase, this
- *   and alert_high_temp_charge_voltage_uv will be applied, usually lowering
- *   the charging current as an evasive manouver.
+ *   between temp_alert_max and temp_charge_max. No matter the charging phase,
+ *   this and alert_high_temp_charge_voltage_uv will be applied, usually
+ *   lowering the charging current as an evasive manouver.
  * @alert_high_temp_charge_voltage_uv: Same as
  *   alert_high_temp_charge_current_ua, but for the charging voltage.
  * @factory_internal_resistance_uohm: the internal resistance of the battery
@@ -615,6 +615,12 @@ struct power_supply_maintenance_charge_table {
  * @temp_max: the battery will go outside of operating conditions when
  *   the internal temperature goes above this temperature in degrees Celsius.
  *   Normally this means the system should shut down.
+ * @temp_charge_min: the battery must not be charged when the internal
+ *   temperature is below this temperature in degrees Celsius. Defaults to
+ *   temp_min.
+ * @temp_charge_max: the battery must not be charged when the internal
+ *   temperature is above this temperature in degrees Celsius. Defaults to
+ *   temp_max.
  * @ocv_table: for each entry in ocv_temp there is a corresponding entry in
  *   ocv_table and a size for each entry in ocv_table_size. These arrays
  *   determine the capacity in percent in relation to the voltage in microvolts
@@ -838,6 +844,8 @@ struct power_supply_battery_info {
 	int temp_alert_max;
 	int temp_min;
 	int temp_max;
+	int temp_charge_min;
+	int temp_charge_max;
 	const struct power_supply_battery_ocv_table *ocv_table[POWER_SUPPLY_OCV_TEMP_MAX];
 	int ocv_table_size[POWER_SUPPLY_OCV_TEMP_MAX];
 	const struct power_supply_resistance_temp_table *resist_table;

-- 
2.56.1

