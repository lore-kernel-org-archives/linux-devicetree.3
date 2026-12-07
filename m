Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618506;
	b=G6ahZJ6KefFBEf+os/XaXb4w8g14eCdcdiZY1aqxU9BDte2czDXpspjhNQhH9LvZytBD
	 gzyoiBrUdXRASsHCkVq78RmOzejMUZHKyCtBMn4z+UE4wKQsd+DXyvurJtgB3lswrnS7D
	 8b1Adar1tp4jYF6xtcAUT//0gmzFj3lOvEHN0I4cVWPpTJJwIjKK6enw0Zixm+8W0rqDk
	 Qddh31qUKPZMuIc5xkRF+J8qmWyOp1qwAjxtEgXWkA7hq+UW0Jq2/VtyqI3sctUzPC3cm
	 4AFEfPXNoifOuQtG86JedajnNHPkSJyqqttaTuO9p+AoH6zgiTnmBk5dfeCwvwfcenA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618506;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mQcV2bVwv+Wxktkt+Mu50HAXL9aaWEUPSymM0nMLEc0=;
	b=WZ4I4QRAzY3B8zwzah5EJa6kT991w0sDEnATb9W2eNdvaRrISU8LoR8xOwDcuomZKkTu
	 jVcH4GcsejvzFHbvW0k1kodP2ktFhgaGRmbqVyAMErKr4PoTsUDJUZvLyEKD37wwJBDWE
	 djyObqXt6/rddfRNZVlQbqOk2XClpx9AvnrIk2ZLF3bXEOefsHAri6HaS7D4WaWVIu4Le
	 e+MA/3AHu5GVkzZQpFpZPdEJMXp0WTLy3nRP9LZ/vpDAb4GHoC5/9rMKCn4jGHtKjRZol
	 sfIoX3oNfv3mZcrMl3dW2JhBPDyrvrtvaS8bq5QBBjn4kc7y18MQJJyJJo8n1WA0zkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="odn85/K7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LgrQD/V/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC4C60A260A
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 04:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC4C60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=odn85/K7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LgrQD/V/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746UIH3297357
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 04:41:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mQcV2bVwv+W
	xktkt+Mu50HAXL9aaWEUPSymM0nMLEc0=; b=odn85/K7T5hjZDJ8IF8NC9QvDU5
	I4DQ7u0JGngwFunwUVLythH2a8brW2lOc65+i1GtNRfgt2Ha3yQRnGb+jWm3vVIR
	5ezpvgwov0/GYu/zNt1okjFTCrI7I8frnQ/ztiro94BzhJASuY8f6c4DT31WMSsp
	awXoyTqkHc1ovj5So3mmJe9mvTPWym5ySK5jqF4DAUM1rL65JMDYweK6copAw+pW
	k1Hbz6lhTt0sQSsZkjIc0GBlhEyPI7zGYsUp0yLK9fvMIv6EdjN4nTXMP/xwV24o
	kZ0VZ204IBSosa3uQ0R5hNZYvI0b82yHncXv1IIreBperdE3ipWaSyeGgLQ==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwwjys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:41:44 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862a5ad18d0so3112017a34.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 20:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618504; x=1797223304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQcV2bVwv+Wxktkt+Mu50HAXL9aaWEUPSymM0nMLEc0=;
        b=LgrQD/V/o2WghW/0Vx1W/VvWXeeE37DcaI/VuhO/bWEzNnrByI/kru58ZKBo1hcxTC
         Dlh9Tt3PW7IzcIzicPROCTc8Nl8Amon6jAFKHdXPwAW9G4zPGfaV2SUvNhL8FQ+7EPOd
         RLQBfEtL8U7Y4UySf8pdamn1BKO/59JLlfGuNUVN9z7s4Uxpj+aEEK4pjuVXVMI8hUhL
         V9ChkHIWHBu6JKbCAi02PbXdvPvfLeKejbnbdi/mKKa49zXAG2cxhAMsHo7xSWWYV7AP
         1sttlXmJFZ6GzLBTfvyalgOw5pahhUqzj0PHAIn1cm1qbsz+HFgI9A3f2QeomljPMhfL
         EG7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618504; x=1797223304;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQcV2bVwv+Wxktkt+Mu50HAXL9aaWEUPSymM0nMLEc0=;
        b=f3iXoMGmkcScFl3uLswL0M1lZG56DKqIYLWaEg8JrVgTS/MmE1iXTvwZnxFqR0/T9S
         x9uA+/5GqqWp796uQjSySIT9erMcmwPuwNTfhML42QlNpLZSG5EBQvOV1zKdJWcQyvH9
         mhMcw++oKx8IGo3Fcbvk0xYp57E00otzPjo3IX7FbyCorxXANSzZPgaooyk0uNA+jdMX
         Ukrbej6OGbr1AshXhpmeSi8BNq/s2P/j6yLXGry0SfdvK4I3nMeKVVw9NFrAoPICRiV4
         jJPsqukdG6EwHAXRWtbiWqCRtHViIv5pdLwY57ENAxa8gOXtVswPrB8ZhseBKOUGwdYi
         DtMw==
X-Forwarded-Encrypted: i=1; AL+hErG1QtAYljUO45NIVJcVkh+xs4+pGhpx5XPT+O/aeHLwxcwBuS1HsAHnr2f83G3xRPrZtyJC1jVl85pf@vger.kernel.org
X-Gm-Message-State: APuU4Z9HleykpV6cifSwmcvF9Jy86KBJ8w6CzPWgBXipxXA6XvDY3/G8
	vbXSQ+EtOj183uEbDX9GA95dYYOOhzPvnPRAqQAEdkLR1YE1mne8lt7dEBaCC82N/FOouM4ojVP
	LUNUoBXfT+kjbdVsbmsLDZRgtgZVGm8WFMwdjS1LXMSf1/oobUdLMOj0M/a3jLN+6
X-Gm-Gg: AZFdTZc26aZ0Iec+vOykYC5dDE4zpGAESlx6RPRXtvgOKmz7STzH7jZkSWOSrObvkKK
	S/dyFltnPsaw8sHXVjMQACOMAlghgJt+CrEb8Xfab/pHXUPr+Xob+7nCzz5DiQElX+dvqiMrbH8
	+oHZ9fu4ZZXBzMsrhhY+b02T8pPmXtK//NOy0WVY3O4f9al3y2vG9YKnpbysiwd5YOPcgMQX6kA
	KXifFcQK2sxABhxkKZ0kTzJBR7v7kgRB1ehopa8yp6cjchz2j4+4wGhlIt3xALGtU4Oy1+WJTYI
	iO+tZVcYpNke2fl/DVyRJcxC3LPe6bhCguHlxiF4bV4YUErIUVGTOe2yccf9NIu5DEyyU4dBEut
	8CyeKqSUyXHN8mzSapbEia3hs1LW18YuYjWtBCRP/p4ZLcM0oB85gS5af69FawqRJfthC9nn9FA
	Q4xb/pFaEPUrZ2qA8BLFFUQF+KsBI=
X-Received: by 2002:a05:6830:2e13:b0:84c:85e8:f922 with SMTP id 46e09a7af769-863f8a3009dmr10658776a34.26.1796618503915;
        Sun, 06 Dec 2026 20:41:43 -0800 (PST)
X-Received: by 2002:a05:6830:2e13:b0:84c:85e8:f922 with SMTP id 46e09a7af769-863f8a3009dmr10658762a34.26.1796618503543;
        Sun, 06 Dec 2026 20:41:43 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:43 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Peter Chen <peter.chen@kernel.org>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v11 2/5] usb: misc: qcom_eud: add per-path role switch support
Date: Sun,  6 Dec 2026 20:41:26 -0800
Message-Id: <20261207044129.1730979-3-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 5MeF7YCHJlqDmQyb5c8Fa7xrSEjdO_pk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfXyP895MrTRd0L
 U/nftaOqhgn1TdXQToGkD0S11xPFv2vSV0l9/+jk9yCCFL6RMM28sw4ofxRSe+qG2r1Cjxo9pHh
 tkeA/GlwIkp7acS1Op2Pk0m373ehPoA=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b163908 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=bTsxaXX5LqAJq7Yjil8A:9 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX6kuKjUJXy92Z
 YdRpqgpbC23Suo2hegUgzGIDY9DTrQqFfyosZI6E4voMyE0NkPnkrUwoI/u/0jkVqUnLqrsYwT9
 5ysHJpFpdwJJ3x8iThrSUm5JFF3908JWSsOw3tLxA0grv2igsz04LZWAk5an8SkCpJvOpMDwfej
 ezvTDPU1ocS1VWN/Y1Dh5BOmcw+3XL+vy0pEmZ7CByM44zZW5L0ljCSdCgUhi85QYP/ggISiANy
 R/ew3LP4eYLxC90e97WgauT8b2ih1m+yn+eU5ne9YJHFbgrlL2ZRxAoCr8GWHI7rW9+gLPINLCM
 5VbtQfFbJh3sd9MFNkDxAUambTj8pYiwmsABusOUmFA2s3bgI6ISlj8iT4EKrpi3M8c/2//iQlP
 5/6gT/Zrbn0uTgOb841l2DwvJzFWwVRWQR/QihIJZHA4lKWrcw5rQHzuXpdlrny7GttbD7WzZk4
 flTJQuLeHNbQgr5yyWQ==
X-Proofpoint-ORIG-GUID: 5MeF7YCHJlqDmQyb5c8Fa7xrSEjdO_pk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

The EUD hardware can support multiple High-Speed USB paths, each connected
to different USB controllers. The current implementation uses a single
chip-level role switch, which cannot properly handle multi-path
configurations where each path needs independent role management. Since
EUD is physically present between the USB connector and the controller,
it should also relay the role change requests from the connector.

Restructure the driver to support per-path role switches and remove the
chip-level role switch. Additionally, as EUD need not modify the USB
role upon enabling, remove the unnecessary role switch call from
enable_eud().

Reviewed-by: Peter Chen <peter.chen@kernel.org>
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/usb/misc/qcom_eud.c | 107 +++++++++++++++++++++++++++++-------
 1 file changed, 88 insertions(+), 19 deletions(-)

diff --git a/drivers/usb/misc/qcom_eud.c b/drivers/usb/misc/qcom_eud.c
index ce7469aa21b3..b5334665ba33 100644
--- a/drivers/usb/misc/qcom_eud.c
+++ b/drivers/usb/misc/qcom_eud.c
@@ -46,12 +46,16 @@ static const char * const eud_port_names[] = {
 struct eud_path {
 	struct eud_chip		*chip;
 	struct phy		*phy;
+	struct usb_role_switch	*controller_sw;
+	struct usb_role_switch	*eud_sw;
+	struct device_node	*np;
+	enum usb_role		curr_role;
+	char			name[16];
 	u8			num;
 };
 
 struct eud_chip {
 	struct device			*dev;
-	struct usb_role_switch		*role_sw;
 	void __iomem			*base;
 	struct eud_path			*paths[EUD_MAX_PORTS];
 	phys_addr_t			mode_mgr;
@@ -141,7 +145,7 @@ static int enable_eud(struct eud_chip *priv)
 	writel(EUD_INT_VBUS | EUD_INT_SAFE_MODE,
 			priv->base + EUD_REG_INT1_EN_MASK);
 
-	return usb_role_switch_set_role(priv->role_sw, USB_ROLE_DEVICE);
+	return 0;
 }
 
 static int disable_eud(struct eud_chip *priv)
@@ -293,12 +297,15 @@ static irqreturn_t handle_eud_irq(int irq, void *data)
 static irqreturn_t handle_eud_irq_thread(int irq, void *data)
 {
 	struct eud_chip *chip = data;
+	struct eud_path *path;
 	int ret;
 
+	path = chip->paths[chip->port_idx];
+
 	if (chip->usb_attached)
-		ret = usb_role_switch_set_role(chip->role_sw, USB_ROLE_DEVICE);
+		ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_DEVICE);
 	else
-		ret = usb_role_switch_set_role(chip->role_sw, USB_ROLE_HOST);
+		ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_HOST);
 	if (ret)
 		dev_err(chip->dev, "failed to set role switch\n");
 
@@ -309,11 +316,32 @@ static irqreturn_t handle_eud_irq_thread(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
-static void eud_role_switch_release(void *data)
+static int eud_role_switch_set(struct usb_role_switch *sw, enum usb_role role)
 {
-	struct eud_chip *chip = data;
+	struct eud_path *path = usb_role_switch_get_drvdata(sw);
+	int ret;
+
+	/* curr_role tracks the role from EUD's point of view */
+	path->curr_role = role;
+
+	/* Forward the role request to the USB controller */
+	ret = usb_role_switch_set_role(path->controller_sw, role);
+	if (ret) {
+		dev_err(path->chip->dev, "failed to set role %s for port %u: %d\n",
+			usb_role_string(role), path->num, ret);
+		return ret;
+	}
 
-	usb_role_switch_put(chip->role_sw);
+	return 0;
+}
+
+static void eud_path_role_switch_release(void *data)
+{
+	struct eud_path *path = data;
+
+	usb_role_switch_unregister(path->eud_sw);
+	usb_role_switch_put(path->controller_sw);
+	of_node_put(path->np);
 }
 
 /*
@@ -348,8 +376,11 @@ static int eud_find_tcsr_check(struct eud_chip *chip)
 
 static int eud_init_path(struct eud_chip *chip, struct device_node *np)
 {
+	struct usb_role_switch_desc role_sw_desc = {NULL};
+	struct usb_role_switch *sw;
 	struct device_node *controller_node;
 	struct eud_path *path;
+	const char *dr_mode = "";
 	u32 path_num;
 	int ret;
 
@@ -380,14 +411,61 @@ static int eud_init_path(struct eud_chip *chip, struct device_node *np)
 				     "failed to get controller node for path %u\n", path_num);
 
 	path->phy = devm_of_phy_get_by_index(chip->dev, controller_node, 0);
-	of_node_put(controller_node);
-
-	if (IS_ERR(path->phy))
+	if (IS_ERR(path->phy)) {
+		of_node_put(controller_node);
 		return dev_err_probe(chip->dev, PTR_ERR(path->phy),
 				     "failed to get PHY for path %d\n", path_num);
+	}
 
 	chip->paths[path_num] = path;
 
+	of_property_read_string(controller_node, "dr_mode", &dr_mode);
+
+	/* No role switch needed for fixed role controllers */
+	if (!strcmp(dr_mode, "host")) {
+		path->curr_role = USB_ROLE_HOST;
+		of_node_put(controller_node);
+		return 0;
+	}
+
+	if (!strcmp(dr_mode, "peripheral")) {
+		path->curr_role = USB_ROLE_DEVICE;
+		of_node_put(controller_node);
+		return 0;
+	}
+
+	path->curr_role = USB_ROLE_NONE;
+
+	sw = usb_role_switch_find_by_fwnode(of_fwnode_handle(controller_node));
+	if (!sw) {
+		of_node_put(controller_node);
+		return dev_err_probe(chip->dev, -EPROBE_DEFER,
+				     "Failed to get controller role switch for path %d\n",
+				     path_num);
+	}
+	path->controller_sw = sw;
+
+	of_node_put(controller_node);
+
+	path->np = of_node_get(np);
+	role_sw_desc.fwnode = of_fwnode_handle(path->np);
+	role_sw_desc.set = eud_role_switch_set;
+	role_sw_desc.driver_data = path;
+	snprintf(path->name, sizeof(path->name), "eud-path%u", path_num);
+	role_sw_desc.name = path->name;
+
+	path->eud_sw = usb_role_switch_register(chip->dev, &role_sw_desc);
+	if (IS_ERR(path->eud_sw)) {
+		usb_role_switch_put(path->controller_sw);
+		of_node_put(path->np);
+		return dev_err_probe(chip->dev, PTR_ERR(path->eud_sw),
+				     "Failed to register EUD role switch for path %d\n", path_num);
+	}
+
+	ret = devm_add_action_or_reset(chip->dev, eud_path_role_switch_release, path);
+	if (ret)
+		return ret;
+
 	return 0;
 }
 
@@ -404,15 +482,6 @@ static int eud_probe(struct platform_device *pdev)
 
 	chip->dev = &pdev->dev;
 
-	chip->role_sw = usb_role_switch_get(&pdev->dev);
-	if (IS_ERR(chip->role_sw))
-		return dev_err_probe(chip->dev, PTR_ERR(chip->role_sw),
-					"failed to get role switch\n");
-
-	ret = devm_add_action_or_reset(chip->dev, eud_role_switch_release, chip);
-	if (ret)
-		return ret;
-
 	chip->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(chip->base))
 		return PTR_ERR(chip->base);
-- 
2.34.1

