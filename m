Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826136;
	b=I/om36H/GqEU1xPylj1wpM281t1pUllTumSy/l2yTbNIEvaKpoiVVmtZJ964lXMsOKa6
	 04MWSoOPx239/aRrNBoKE6SXnhsuBJJqydVtIkiVTJGTrLWVfCAuM5SAhem+kkaQGfcH7
	 /z5cGk4sNQqD96Q13VreEZOdBm+AxCi6yZdX1fRtGVNtq768FwvKplVm3Touf/OEuMsIi
	 lPvke0VD2opMwIr4pr+Ig1YDA0nIxfCFwVoBt8sbUD36Q3ltn9XF7F8tAKVxlNEZYlvvW
	 WGzBBvDkpSQpZSF+ukAAbb/wupZSSl1rWCa1h3eOl5PcXasdHlK0PXye0DvnseQJtRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=01FSnBmOrlnynIRnK8eegU42CwYBmEvh2xYEwdf/kNw=;
	b=eUDqrf5k/+FB0aQQvLza51lx4B63v6cPjgxb33ThcX4L7MM/vrURFY576j9qQjN2iLbC
	 yAiy010+qhWpwMpmUITO40arP8I7ARYynw4SHA1vlmTOgl9PJbE3h6HGYPjidDC550oOp
	 HvNCEjCW3heEeZ6a8bJeB1JtjbqSLXqdG4qSRvq1i2dH18nwjQj61NFAH3M/imS0kr3lQ
	 WZVnx9rDyUGp0sZloUMS6QczEmciU7PpM3C065dRF33EqeHdISYuWjl3+rPFklTVH3OWr
	 dsqwBt4XqqteUt7kw0BUb01VocSCYQaKgCK8GoX6E9JwXUxdAg1CldBJ/9yyvS0LQQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l63BhAQE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eNH44HpN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD6B606A334
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD6B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l63BhAQE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eNH44HpN
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRUg3665740
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:22:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=01FSnBmOrln
	ynIRnK8eegU42CwYBmEvh2xYEwdf/kNw=; b=l63BhAQEHhn0odlDFGi+tc5ZHsh
	E5kNVSaOrfI1fCCS2OYa5GgFSirMM9Ia4qcuyPKa83EqHgDRIz0ndML10XxpGUY9
	5JZ64Ky/v40HJS+98eY1+o24iOFDgNf1TLY1xOJNfj/v/6W9u82JwIhfZ1zqMrSh
	UtuH3kF4fMV5uxtqZ0jXUhuOTzhEBhoZ6pkjbJD2nqp5yxJrIevRVaj2oMzgW4mU
	kGQP8F9x8TfWO7B9EvX5Az+CmyaQkPh3yl5w4DCSE25rXZeumDfgj77+f2G2+kG2
	rKuW1upNkZ8zUZH9+sLIh+tkVAl1TLXcEboH/MTv6HBfQP8IRb7Qzh+0vPg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab0n7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:22:14 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f19a986336so7213115ad.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826134; x=1797430934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=01FSnBmOrlnynIRnK8eegU42CwYBmEvh2xYEwdf/kNw=;
        b=eNH44HpN21k7HziiGk2I3Bra+oI2jmKaJ5FERA4m9tEn7HCe5gi+VpWScjOwUEOkIW
         dovXkdegNmGaziB5B403i0LNrM4u787KnMTXC1AqFsO1EiOWSEDPdIJjOxYf9OuX6623
         kRWtiLscXT8uovw6SQWrHQTNjRN2bsGaAxS2h+GIjcgH7vWe6l8XERQ4RMPOWq9VPpzd
         EkFJK31lm57P6AmKc7ouHq2t+mgzfq/iIhVhWjzibjIy5GOxsbMT4iE6B0kW2zfuN5Md
         bKYpN8lYUWFOwuump0A0HR0FHAJLb+zGLRCbkt6AtKH1KFXRmgDp9D0DxCNj+ZczOS5w
         odCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826134; x=1797430934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=01FSnBmOrlnynIRnK8eegU42CwYBmEvh2xYEwdf/kNw=;
        b=bryiMbD3vrN98rRU7njR2rh94hdode4VajnrkE1QWp4BSTwBIrbiaX0OAUGlM8FB9Y
         bYsFvKpLjGtUusnAvoQ7RGPqcUz6hCxMwoWpeI0ID/H2gGqGC+PnVz7Xjq3tVEt0GLT7
         5mSer1HCYJYkqNZvmiHjfHJNKdVtou2Kr33vLgPP7HEgk7R2GYhn4JtI0hF2uwdRAv+V
         4Uda/po8H3vcTn5A3VxLjGzB8ZsdnTYu8dIOpFHj+LudBiIGftes75N47jhstGg/M5g+
         Mhf7zLtlg/iE2CXJNiZqWU3jNNMElnhu4RSdbRmc9oSFX4qgEeWKKixsfH+qv694TAMV
         c/Tw==
X-Forwarded-Encrypted: i=1; AL+hErHJqv15FXHaNt1+blAtyCQ3rj7y5wxUiNpi7aZ2B2klpooKWmjg9XLSlycVvreYeLHswI4ClHDMMjSK@vger.kernel.org
X-Gm-Message-State: AB4q+uGn4W3vPmCeYsWIT7EzO5Uj04X2IRD4bNhGxBrbwPaE99reR/fF
	wKJxGdHo11P0Hc03RaMX1ehPkVP9CvfMc6vxUn28pbuwC3fvj2JPlB838C7ZYa2BhArawxJb0WD
	XtoUV40fhZFTQy897uy4vbqcMw442HlSPCDsL/ccEgmLYP1zXrrocp9BdFaDUrP9B
X-Gm-Gg: AZFdTZfUJqmvDL3OdasCOP+2FfjPBDqiLhrehbjHwDDLMCBWUslFd3S+s1pzGF7Rrg/
	CBgvXjTfbJJv7TwDT14lELmxpdsAOo3azeR8ivLJveDqJ9sKyKOYlsYA8+SprTjGe7iIAq3+b0e
	eSvcyra6Fn7hCdiVnxbV54tbJONJaWfLHsRBmpmdQpZfsS0O8/DPVPAdNW8yF7DEqJCype+irt/
	JzArCxzUsCwM6vqaRnGDy0PzGPDhos0MxeuOBf9IorXyVk2/MiO+Rt7cHraUIwqpwD3u83kmwFc
	6n828IHYDM8D4e0hExeG16vyr2508sYFDijvfKOjeSzhHGueo1k8up47LUvVYCki+K54jbCdQLr
	egKpGXMl6hlmyQj1icLjQrRqcLBxXWriF2wLZdi4Eag9v95C6u0bsHTceU2x+/3bUwzWHCcyodJ
	McfJhqMA==
X-Received: by 2002:a17:902:d98c:b0:2f0:a586:81d9 with SMTP id d9443c01a7336-2f42c55db7dmr33295765ad.50.1796826133745;
        Wed, 09 Dec 2026 06:22:13 -0800 (PST)
X-Received: by 2002:a17:902:d98c:b0:2f0:a586:81d9 with SMTP id d9443c01a7336-2f42c55db7dmr33295325ad.50.1796826133238;
        Wed, 09 Dec 2026 06:22:13 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:12 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 3/7] usb: dwc3: qcom: Recover controller state after power loss in system suspend
Date: Wed,  9 Dec 2026 19:51:48 +0530
Message-Id: <20261209142152.3389756-4-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196416 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=96wO7xNgnMC2D7FjpbsA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: r3EB6VRyaDJ0zFV_oOf8nj4rXwRYr6WU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX43BwobpjlVfq
 UHZo0tCrJkDwxYQvNKJEWwAARM6HDcGs2+90/Nds2dYybcySYmX8zbVO5TK6zhZX6nkIeA/dQjv
 G8PBgXikv6rIysNfE650VKD3ypRTlgC4yF5qTjrfncEE4HdKFM+hzVh+8NS2vB8fVvLrZJtboOJ
 B5OT2k0QQfHvn/wZpsOP73zT7YMs3QNu/339+ZjyQlTpuNlUF4RiORnWuNtm4FG2WkukOkgPbdE
 c30iRorDVKpHuHDPPm0wyG+gjKhof1SvBlyibOu5bnlGGmklMdOmmABg6a3Zl/2P4MsfVJ0WCX+
 G0xSTblSzq6U+o+UpznlFnEcgGsjaTSFB8+mHWn6/oXmSF4EL+eBaGRwIrGcTIAV+q6p5vpojrw
 BRaFx5GY152GDvo8wqEy/joW/xWGMMakDqBenydX5i59200rajUxJimgdUwBIdMzMypzPpROf9y
 5JFGGfP/IqiO8GpOGtQ==
X-Proofpoint-GUID: r3EB6VRyaDJ0zFV_oOf8nj4rXwRYr6WU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXyP7TcmFBi029
 0WqAtLizvbjOlydsxMW+Oz34IsUWD/vn9TYD5dFevqmDnagOiG+J/h1wD9DUX3sNMXtlf4T7H9G
 i6M7BNzhCsvyVbgXMjGOXsFBmW8OYwc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

On SA8255P, automotive platform requirements call for powering down the
controller's GDSC and entering VDDmin on the APPS side during system
suspend. The controller therefore loses all of its state across system
suspend, regardless of whether wakeup is enabled. Runtime suspend does
not remove power.

Add a per-compatible flag, power_lost_in_suspend, and use it to recover:

 - Assert and deassert the controller reset on system resume, so the
   controller starts from a known state. Skip this on runtime resume
   as the controller keeps its state there.
 - Set needs_full_reinit, so dwc3 core powers the core off and
   reinitializes it on resume. The xHCI host is then reset as well, as
   dwc3 tells xhci-plat that power was lost.
 - Return 0 from .prepare, so the PM core does not apply direct_complete
   to a runtime-suspended device. The system resume callback must always
   run to reset the controller.

This follows dwc3-imx, which also sets needs_full_reinit because the
controller loses power across system suspend.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 46 ++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 9caf4608bf3c..bc2549923ec5 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -70,6 +70,10 @@ struct dwc3_qcom_port {
 	enum usb_device_speed	usb2_speed;
 };
 
+struct dwc3_qcom_priv_data {
+	bool power_lost_in_suspend;
+};
+
 struct dwc3_qcom {
 	struct device		*dev;
 	void __iomem		*qscratch_base;
@@ -89,6 +93,12 @@ struct dwc3_qcom {
 
 	enum usb_role		current_role;
 	bool			has_eusb2_phy;
+
+	bool			power_lost_in_suspend;
+};
+
+static const struct dwc3_qcom_priv_data sa8255p_dwc3_qcom_priv_data = {
+	.power_lost_in_suspend	= true,
 };
 
 #define to_dwc3_qcom(d) container_of((d), struct dwc3_qcom, dwc)
@@ -437,6 +447,23 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (!qcom->is_suspended)
 		return 0;
 
+	if (qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg)) {
+		/* Runtime suspend keeps power, so there is no state to recover */
+		ret = reset_control_assert(qcom->resets);
+		if (ret) {
+			dev_err(qcom->dev, "failed to assert resets, err=%d\n", ret);
+			return ret;
+		}
+
+		usleep_range(10, 1000);
+
+		ret = reset_control_deassert(qcom->resets);
+		if (ret) {
+			dev_err(qcom->dev, "failed to deassert resets, err=%d\n", ret);
+			return ret;
+		}
+	}
+
 	/*
 	 * If a later step fails, the wakeup interrupts stay disarmed, as a
 	 * level-triggered wakeup line could otherwise keep firing while the
@@ -710,6 +737,7 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 	struct dwc3_qcom	*qcom;
 	struct resource		res;
 	struct resource		*r;
+	const struct dwc3_qcom_priv_data *priv_data;
 	int			ret;
 	bool			ignore_pipe_clk;
 	bool			wakeup_source;
@@ -721,6 +749,10 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 
 	qcom->dev = &pdev->dev;
 
+	priv_data = of_device_get_match_data(dev);
+	if (priv_data)
+		qcom->power_lost_in_suspend = priv_data->power_lost_in_suspend;
+
 	qcom->resets = devm_reset_control_array_get_optional_exclusive(dev);
 	if (IS_ERR(qcom->resets)) {
 		return dev_err_probe(&pdev->dev, PTR_ERR(qcom->resets),
@@ -814,6 +846,8 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 	probe_data.ignore_clocks_and_resets = true;
 	probe_data.properties = DWC3_DEFAULT_PROPERTIES;
 	probe_data.properties.skip_phy_init = true;
+	/* Controller loses power on system suspend, even with wakeup enabled */
+	probe_data.properties.needs_full_reinit = qcom->power_lost_in_suspend;
 	ret = dwc3_core_probe(&probe_data);
 	if (ret)  {
 		ret = dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
@@ -902,6 +936,14 @@ static void dwc3_qcom_complete(struct device *dev)
 static int dwc3_qcom_prepare(struct device *dev)
 {
 	struct dwc3 *dwc = dev_get_drvdata(dev);
+	struct dwc3_qcom *qcom = to_dwc3_qcom(dwc);
+
+	/*
+	 * Resume must always run to reset the controller, so don't let the
+	 * PM core skip it for a runtime-suspended device (direct_complete).
+	 */
+	if (qcom->power_lost_in_suspend)
+		return 0;
 
 	return dwc3_pm_prepare(dwc);
 }
@@ -946,6 +988,10 @@ static const struct dev_pm_ops dwc3_qcom_dev_pm_ops = {
 };
 
 static const struct of_device_id dwc3_qcom_of_match[] = {
+	{
+		.compatible	= "qcom,sa8255p-dwc3",
+		.data		= &sa8255p_dwc3_qcom_priv_data,
+	},
 	{ .compatible = "qcom,snps-dwc3" },
 	{ }
 };
-- 
2.34.1

