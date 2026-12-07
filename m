Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618512;
	b=C+PWiofkc6xkVGoHj/kT/5rMMlLqDCEx/jL8KgiYhSB3Zz1i/haaHi2NtN1ov0EyphvB
	 sZIROHPKClILCwYs7L8GBGDnb/gUIFsJUjnlbYN7lDtcVTw8WXM7wWJlwn9CyFxDwBnQG
	 153SAPIzxvFDyeR/O2r6SB+f3n/wR5Ze97OoUH5Ea4G7cns5jDFTNIDI5Pl+C5vHvrJKK
	 mnVxTZbXk66Kwm+yJi55ZeD9STTCwN8MTqauupzAnxxR1RRKyzLAtolb4HNv9l5GaTeJ0
	 2CkPx6GFV+IxammVKI85d2uDvZumi8/PzSwMxAAFofoq0M8VpHu3HtLUOY06f6Tr3JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kP+gI64LcG4NeNIlax1xyZdMxk9hZdSdggJZ0wvfEwo=;
	b=I18rN6vIsmO1BfsVo7I2y3dsvssGX73jUyiwtvxgNacwvzQeSp7Bf+eI+0erFAJNNIrD
	 fNZ7I52pPD7CkEGBp7QqE08Q+XsdBuL4vJfjxVBzUPBtTxVhvHcx4AoBFckY2TyTa2DYZ
	 S2kAugr7kYZk2O+UltDLBnf2t4NyZaSCm3YxSR2fMRt0Y5VLDXUa2df5HxhvUdrBvpsVv
	 O/rqBZrECKHmdng30yxeAQl5TGvd5dLWFDXou14sX8kx9lySOPPsXKVTVL+vWjnYNGnk0
	 DE8o5GMsCMAC7VlhhX4H2Zqy1HmZXFrr+h6kwFKznO/0XBHTPH0yvb0tcDZceEJXtWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGyXJ3XD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EMLInr88;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E727560A2617
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 04:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E727560A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGyXJ3XD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EMLInr88
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746dGg2575572
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 04:41:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kP+gI64LcG4
	NeNIlax1xyZdMxk9hZdSdggJZ0wvfEwo=; b=WGyXJ3XDNlasrElWWebHuqga6dm
	QpZYMPekZveXyakMVF6/NTNlAVN1NmZimdlGHhS3opPCNyh0GVWfOOPwGDvPbUyd
	SBTb1scZEJkVPjwINxpJ0uROrUINFDyWoAyvpiR5zNY0CjLN9A59xhBxIaG0uheE
	HjUq17nQaOYJktRkxOODqDojk5HRN8mPO7KwJQ0NRMkfXqCMP4fCm6V03nIK3XDK
	pKQZNJ//SjQ6o1B+elQowRXoBwvHjT5xdTPWAMZfw8JadeNA02coDVuOg9dH8Ig9
	jiN0329tWHQOMOan8YYk72l3ExesiEt1ZEcqa/4wH+pO0Cd3/YWWrseqLew==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc5hmr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:41:50 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71be335b7b9so3565835eaf.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 20:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618510; x=1797223310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kP+gI64LcG4NeNIlax1xyZdMxk9hZdSdggJZ0wvfEwo=;
        b=EMLInr88QOUY1a+a4wHvw6E5bR5M4LTR7xggrG0jxznhcaF3sG+kOBAIjMAWe5lJ6g
         UgNNNAd1HJb9Pf7qL2lFnya6CljWSlX0YaCW4RZngrYXrwwr9iOHnzoJMRr7JHzQ6zkB
         RW4hrqTLmkZ6T10q6IK5EIFpBpqF8oNehUDDD39PcMQvN48L8ym2S4fuaiK9agvoo682
         JpSqq2jybVFP24TG178qioSRVQAYbUIJPL6k3BAySfy0XY9Hb6TQ4hp4xkFPI0m7SWGA
         JsA5U6rYt6Dq1jl9kgMJEiGKZmOVNcKdQNAMmsacUxM+LMUAYIQN9f2w+yGAFwGR/R0u
         3X5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618510; x=1797223310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kP+gI64LcG4NeNIlax1xyZdMxk9hZdSdggJZ0wvfEwo=;
        b=NVd3+Nd3UMRgH7oCbydZa5ssm4Hqpdr+X++B4eUEE/4tslfpxPA1bbD+RE+fQOfEwi
         SWEQ7pTXgaQ5i1dIBR/wjxC2Fg2FnnDAbfVf9r3tXTiWsx7qM/8BBCO4R6yX5FloLEb6
         KzpBdzzsA1KxOGvbZlFoqZl0Gj4PpcKjGumBzayHWueDZ5sOh8hzVH/rbqwfq3XtIwhA
         dipdDrl7Kzemn7BLLakBvAFOUZ6/At/tKZLBZ+EBkZASk5Y4VnOpHcfazapSH8IaTcKl
         +esR8NWV0EEejVqcTI2Qe/hrmoaJpKy6z4S32fDrczS80xFB/yUL7pzKbfzuvrRDy0GP
         pKCg==
X-Forwarded-Encrypted: i=1; AL+hErE8mbqEcNe7oEbGaaUnRR4IzZqvumNS6SnGK4egCxaZssoSHQv15N9x6vINrpv+FSC5SL9B91e98prz@vger.kernel.org
X-Gm-Message-State: APuU4Z9zdxpyljDK176bveKzUDcH16nMGSd4nUzBDy9pziQUdakSHHCQ
	iFWDn57tZSRlNy1mp+XSjR8USVpksNtZyMCjTbP7a6GVkgfLPMGIzHnHksZ2aW9K7gqjs7SYscn
	0FMFGASRGvTa4FEXwacdk37gx5qJluN/zFde6JQdQHGnhLkGswSQ9r9HwMn6oX6B4
X-Gm-Gg: AZFdTZfcWn7enp6YJ3dDKUiyC9mRreK8GURQM55fXhXj40V8zqaSfhTI0Zo2lNdC/r+
	KFYsxbcPmuLvERpkoNNjwdyWU1+uAxY0q8If0yzsHfGDhaQIV2jY4YYT1C0+PXo32/PYGX4QWws
	sRphkBp0PAVFWYDleFQ7gbUU8McjbeItyRuuOoHD4unEDlvlWEr4Two7n9aLiOCkM7cZa+OwqP4
	C8yuQmo03q5AHFTO7Elk5B1gc79VZ/0KH7+hSqJNOEGwqQIDLcqouUV1s0lJVnh22pcijx4GiS+
	qEsfMW1a3bpbj3bY/FHBvsRfQBqwbgCG7KK5Yinwd7R4BpPCUScck82L33cQaJenBu6MUkA3yh2
	6UChmq9Uqyl/QJgYOhw5SWI00WApNZCgTTXQvDz9KzZh/V4oUrGeRKkJr+xaUH88/0ZVpW5EBvL
	3Xc7w7dgdSIo1Zp0G4ceWVxkcwhqI=
X-Received: by 2002:a05:6820:5208:b0:71b:e2fe:5af2 with SMTP id 006d021491bc7-71bf21c49d4mr6479487eaf.78.1796618510148;
        Sun, 06 Dec 2026 20:41:50 -0800 (PST)
X-Received: by 2002:a05:6820:5208:b0:71b:e2fe:5af2 with SMTP id 006d021491bc7-71bf21c49d4mr6479472eaf.78.1796618509630;
        Sun, 06 Dec 2026 20:41:49 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:48 -0800 (PST)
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v11 4/5] usb: misc: qcom_eud: add role-based EUD control
Date: Sun,  6 Dec 2026 20:41:28 -0800
Message-Id: <20261207044129.1730979-5-elson.serrao@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX7Ed8YOtgtYI1
 kiOmSU/HvrK2SAo/Z5NkMwCq8z3aACC1NNyu1y+gqL3FgLgw8zu6UVLp40ajJMqkxuPGuvUeLMo
 nimp6JgSiCn+pm4ta+L0ci6LSTjrY/E=
X-Proofpoint-ORIG-GUID: K7KFErPrmZwLWfoUtFrBLQhkkJE5_0L1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfXxWcaKp+eA5mt
 fV79CAd0v0NlY4sDzxuP7lhr/OMyr8MEkOsqSWVgF2/WvItVX6q+5HF+exaSwX0Jbiv/6KXRBKC
 wn5qXaO76rhH8n14gVN2apwGyQlV42NUTk/ns6NqXbhknFsZ7Gb9e0Lnb49Ehn8RCbxLBaTOOgZ
 Z8Ymtnwrye3/3roASYBXNwoPF2oI+GSuAzB2NxkI/dR5DDkYtdfLcesQ1EdKw32fTDxKc7ebgk6
 Z3HBtS5ZfJV3daS+aJOT0H3OFNjazxGO8lPx+ou0TUHCYPsuEkft0r4UB2AIexP9Q4Y17Y2xS1Z
 saFDSGOS/xBwg9H7VpUsYA2BIZk3T0rv4YjpS+9hDO9GlfD+yKT4MySHCWVEKlVirPdL1ZPkOsc
 behrUnMOPid74RUyRMDIK8xPQ24ENnCF+HaOz8Fc1kRlqYsl0xx1x+YD9Iy4qw4/gqrLCgMOFRZ
 /HVOIzEsoIzPoSOYurQ==
X-Proofpoint-GUID: K7KFErPrmZwLWfoUtFrBLQhkkJE5_0L1
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b16390e cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YKK-c5bBAu3nLoGgrlsA:9 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

EUD functions by presenting itself as a USB device to the host PC and is
therefore only applicable when the port operates in device role. Keeping
EUD enabled in other roles provides no benefit and unnecessarily keeps
the associated PHY resources enabled. Furthermore, enabling EUD in host
role can cause the USB controller to misbehave because the EUD hub
supports only a single upstream-facing port.

Address this by treating EUD as usable only in device role. The
role-switch callback enables or disables EUD as the port enters or
leaves device role. A sysfs enable request made outside device role is
recorded and honored when the port subsequently switches to device role.
Additionally, synchronize EUD state management across different paths to
avoid races and maintain consistent hardware state.

Reviewed-by: Peter Chen <peter.chen@kernel.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/usb/misc/qcom_eud.c | 70 ++++++++++++++++++++++++++++++++-----
 1 file changed, 62 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/misc/qcom_eud.c b/drivers/usb/misc/qcom_eud.c
index 9566e5373b9b..2e2cf8b48464 100644
--- a/drivers/usb/misc/qcom_eud.c
+++ b/drivers/usb/misc/qcom_eud.c
@@ -16,6 +16,7 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
+#include <linux/string_choices.h>
 #include <linux/sysfs.h>
 #include <linux/usb/role.h>
 #include <linux/firmware/qcom/qcom_scm.h>
@@ -58,6 +59,8 @@ struct eud_chip {
 	struct device			*dev;
 	void __iomem			*base;
 	struct eud_path			*paths[EUD_MAX_PORTS];
+	/* serializes EUD control operations */
+	struct mutex			state_lock;
 	phys_addr_t			mode_mgr;
 	phys_addr_t			tcsr_check;
 	unsigned int			int_status;
@@ -178,17 +181,33 @@ static ssize_t enable_store(struct device *dev,
 		const char *buf, size_t count)
 {
 	struct eud_chip *chip = dev_get_drvdata(dev);
+	struct eud_path *path;
 	bool enable;
 	int ret;
 
 	if (kstrtobool(buf, &enable))
 		return -EINVAL;
 
+	guard(mutex)(&chip->state_lock);
+
 	/* Skip operation if already in desired state */
 	if (chip->enabled == enable)
 		return count;
 
 	if (enable) {
+		path = chip->paths[chip->port_idx];
+
+		/*
+		 * If not yet in device role, honor the userspace request and defer
+		 * EUD enablement until the port transitions to device role in the
+		 * set_role callback.
+		 */
+		if (path->curr_role != USB_ROLE_DEVICE) {
+			dev_info(chip->dev, "Deferring EUD enable until port enters device mode\n");
+			chip->enabled = enable;
+			return count;
+		}
+
 		ret = enable_eud(chip);
 		if (ret) {
 			dev_err(chip->dev, "failed to enable eud\n");
@@ -226,6 +245,8 @@ static ssize_t port_store(struct device *dev, struct device_attribute *attr,
 	if (port < 0)
 		return port;
 
+	guard(mutex)(&chip->state_lock);
+
 	/* Check if the corresponding path is available */
 	if (!chip->paths[port])
 		return -EOPNOTSUPP;
@@ -307,14 +328,18 @@ static irqreturn_t handle_eud_irq_thread(int irq, void *data)
 	struct eud_path *path;
 	int ret;
 
+	guard(mutex)(&chip->state_lock);
+
 	path = chip->paths[chip->port_idx];
 
-	if (chip->usb_attached)
-		ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_DEVICE);
-	else
-		ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_HOST);
-	if (ret)
-		dev_err(chip->dev, "failed to set role switch\n");
+	if (chip->enabled && path->curr_role == USB_ROLE_DEVICE) {
+		if (chip->usb_attached)
+			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_DEVICE);
+		else
+			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_HOST);
+		if (ret)
+			dev_err(chip->dev, "failed to set role switch\n");
+	}
 
 	/* set and clear vbus_int_clr[0] to clear interrupt */
 	writel(BIT(0), chip->base + EUD_REG_VBUS_INT_CLR);
@@ -326,7 +351,30 @@ static irqreturn_t handle_eud_irq_thread(int irq, void *data)
 static int eud_role_switch_set(struct usb_role_switch *sw, enum usb_role role)
 {
 	struct eud_path *path = usb_role_switch_get_drvdata(sw);
-	int ret;
+	struct eud_chip *chip = path->chip;
+	int ret = 0;
+
+	guard(mutex)(&chip->state_lock);
+
+	/*
+	 * EUD is usable only in device role. Power it down for every other
+	 * role to avoid keeping an unusable module 'ON'. chip->enabled
+	 * preserves user's sysfs configuration and is not modified across
+	 * role transitions.
+	 */
+	if (chip->enabled && path->num == chip->port_idx && role != path->curr_role) {
+		if (role == USB_ROLE_DEVICE)
+			ret = enable_eud(chip);
+		else if (path->curr_role == USB_ROLE_DEVICE)
+			ret = disable_eud(chip);
+
+		if (ret) {
+			dev_err(chip->dev, "failed to %s EUD for role %s: %d\n",
+				str_enable_disable(role == USB_ROLE_DEVICE),
+				usb_role_string(role), ret);
+			return ret;
+		}
+	}
 
 	/* curr_role tracks the role from EUD's point of view */
 	path->curr_role = role;
@@ -489,6 +537,8 @@ static int eud_probe(struct platform_device *pdev)
 
 	chip->dev = &pdev->dev;
 
+	mutex_init(&chip->state_lock);
+
 	chip->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(chip->base))
 		return PTR_ERR(chip->base);
@@ -539,8 +589,12 @@ static void eud_remove(struct platform_device *pdev)
 {
 	struct eud_chip *chip = platform_get_drvdata(pdev);
 
-	if (chip->enabled)
+	mutex_lock(&chip->state_lock);
+	if (chip->enabled) {
 		disable_eud(chip);
+		chip->enabled = false;
+	}
+	mutex_unlock(&chip->state_lock);
 
 	device_init_wakeup(&pdev->dev, false);
 	disable_irq_wake(chip->irq);
-- 
2.34.1

