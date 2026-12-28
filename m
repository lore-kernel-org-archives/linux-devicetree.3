Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465919;
	b=4zOVKzxfg417Jm8hfKEhWbC1v5nFDOCNDf5aiOqiMBapMLV3S3Xtvb7J70xUXFOGLrBO
	 9U+T1mr4479vwiygwdzhOjBvsO+vKLeT2hRhlUnsF6dBrJvvhPetoA90Gch2O1u5mXxH4
	 lh2qVUt50mJXSatyD2n8+e21VUOROdLkdYVTaXJXdOHnJhFaV7MFtL285FA1UKIFq4LFP
	 hy/cHAZn/SBE62ihDDP+KfX5fgZNDP89VLi9ymv1hbGeevY3tSiT4l8zNvmptXoAMYtbu
	 373fy481zforMvh3wnwcoKgEC3Onh6XteDv3YVMX+2aKf0EQFzwB1UANlbtm0m+Ni+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UlKjGYPi1670pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=;
	b=X4aDfGKBaEkpEHjEon5KAdxugDl1U5uu7Mq0fwL2IkAt9F/PwhTANyu4LzReAD8sgoN7
	 td/p+SsjP1TChH1nUHEjiI1DQHlrjGPG4heE2oXloZYvB7i6MBoGikzt49mtkbjbgwqgA
	 PHg3UGAo/5wrUkZ6cgL/mzbd7ykq0j1mbHG1nPg3HU59edOMVb1H9pNv1reWI+LGyG+aL
	 sMHbhOROEKYF+F/HA5hdQTNW6n015/T3M4SxUB1u81kFxxikJxCwFVYYJG6dwIlW4IJAn
	 +uXYc5Dj8hhI56wLIqVEqdIL6LPrQN8gpSrmcVriF3YWmOOlFL9G1yeFPrr8WMYg+Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5GRrvoM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkyMrO+n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA90606A68A
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA90606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5GRrvoM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkyMrO+n
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBqEPe2639731
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UlKjGYPi167
	0pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=; b=I5GRrvoMdGV5544OAGR26dAS5H9
	VBSqYqHrdifM6/r2ogYlx9CBbwZ2+ycYpr2XGLDwlCUgUq1QjpltexfSEe4lrW5L
	/BZb3Owt3wQOUHGz7lAnbK5q1UVJRhkn5LhusAeXa8ocA4xKSVaBuiArmC86mQv8
	ws/B54LVYSmipUzhqa/HlRR94GmIEBu0OGj+ufBC+x9IiY/0XB15ypFevKkBIxyi
	gAJRlBoFuWStCga1+d1G3iqhJQtOuYkfaxYDXEWoKQygBNHg89tHwrfqQlrqa4Yx
	0Sx4IY3uxwGmQVDyoXznOwSFHLbMh+Wa22l1c8YlZnimMvQ8SDlgdlr4XyQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7ndpn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:57 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1b324c797so3333659a12.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465916; x=1799070716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UlKjGYPi1670pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=;
        b=CkyMrO+nnFrqAaPjn6F9bfFT2haj7oyPIiZ0h3z5YpYe7K5w7U9FuXTNgAdRWPSuQJ
         3GNSy94W2lZEAf5KnNjMAVmUYMsNmIOdfwoDOGq5ksS4OP9am9dtxQZhor57an//3p7z
         sJz0cF8Mg3Dte7QZL2YfrIUuYcIhbNA2tiQNPVcoBmsBNrmWVmLchk9UgBxEOxEvgoop
         KJyhhCLi402eH47zr5Ma+/M79gnkqHtG2Gvb3QT65DzkglqYCZ1UL4Kgr3yNWpAK+zPg
         nnBldY0/kuItniuFrA1FTKZEprptY/UcsLe+iuh7geJCENjRPF+ba+dvNOU5uu/Vlcsg
         sePA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465916; x=1799070716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UlKjGYPi1670pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=;
        b=DhRe0lDjOhAtnYJ1c6yrp0n8Z+Lj/71p4li0yJ7FNNQeKjFpacCl1UkMuNzMTVb707
         GZIvwCHW5G55V3ezXzT++DfAStutlKXQVGDBUyKf8bXf+6i7JpJ6NAftIXL2TXQI306S
         AvVhCiPSPR9ryvOTzse+L0Z5G3M5tyjfcETFkRLHhisuTESHDEjMzGeKbljeRLYtWU08
         76VSwIDz7Qtl5herTiowX81wEEcsWSUKrpFW7ugunfxVlfmb7n9/wB588a60zQM7AqMd
         4bwRWREOmS2fiNfKkUo85tO2iXTPMHGcZsJjMa36qgjzf/91iCoGmjU5Qe11jK7KVjcU
         1L/g==
X-Forwarded-Encrypted: i=1; AL+hErHnx55GWUg0VHBS+Lgn2Zg7bK/mGZHGUhdUtistahbU1kNZy+WCLzh1M0BL+1ZKAG/hQOMhNnp0NzpP@vger.kernel.org
X-Gm-Message-State: AB4q+uH8M2Zpk0xY55CXMNsTts4q6VKG5aON6WDUOhkrKSeUkZxJBBRM
	Zp2hymV8EFRKL8NC0l0kbIsbmr+DPy221YoHkKhH9egDK5dKhJAmAE2WvlBnuLX1jmVUGnQUPrc
	X1vRwPtK8xOEJ1/lHt65t9ypUuZGwMQjsQ6/DfvChppTanx0Tsw4F2l60EmaamEI5
X-Gm-Gg: AZFdTZcwmcUDcvJYzmn1dfNA9kUr8b03aaZ6cIXuzxKxLdMFoP2qCpSZ3bATM8FUGp1
	hIt1u/lFnDGVhpPq+4iaYjIngddUPJB3l8InkKsoscKProLg706wMt+uypBq/p1mJ+PzOHHtyaa
	me4i2cO1cH9NxesM2aOiO33tdVtQCww6B8qfgyyeA4v7FLfSTE5OJkUqk6+Js+FyvgEu7bvmVN9
	r3kS86t5BZSLd7M5r2UvCLeYHQx/fUK7h8rPJBykDyKMoLFPbjT/XVn6Z2rQImzspKkRA4vUftr
	TIylrff0wu6dEbiSVCSw9IBEQo0tJVoYWa4x0Zjn2w8qWxRJ2AzZyL6ML/jxTsR3zQjEokLWRmz
	PwGX4VpiXox6ELlcXGEBR5CaEUYwL8RJlLVvd51IXdG0EnaFV2FMPkmYhev97BHhb+fDLozPjRh
	Zo6tl8BunP1tTILfc=
X-Received: by 2002:a17:90b:5287:b0:3bb:c456:a8c3 with SMTP id 98e67ed59e1d1-3bbc456b1acmr13810847a91.47.1798465916291;
        Mon, 28 Dec 2026 05:51:56 -0800 (PST)
X-Received: by 2002:a17:90b:5287:b0:3bb:c456:a8c3 with SMTP id 98e67ed59e1d1-3bbc456b1acmr13810829a91.47.1798465915784;
        Mon, 28 Dec 2026 05:51:55 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:55 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v7 6/6] usb: dwc3: qcom: Enable VBUS override at probe for default peripheral role
Date: Mon, 28 Dec 2026 19:21:15 +0530
Message-Id: <20261228135115.2721732-7-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-GUID: -ZHYozr5dZmIYvVP1nOBCi25NB_Ps-RC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX231C5P7Z+3CZ
 THVOP0Fev2t0URhNHRWKaBopteTV49p9PMyo6jte8NYcoPgoK3injbqxtj/JSPOQIjpRfh1Za/p
 Dlo32LRxwVDJ59tw5qgP1F5hd8uIxzSNiVvoXOuXII2mooFiTiBYMbScLyblLlq+1f0svWrAMEn
 jIzCzZAYvmkt/Xg+AKHlYc1MCTDBYPn/A/VTHA1is1+BdgeZLC/Aq2uTyP/Il+U++qbjpcsNpSB
 1G2f++AXssNwU+TFER+FKo3vZy5ijwb/azUOhCCTiiY4+FmOE3U4UhvzvrHrDf9K1jRh0wdwd20
 8PdgCV1UYmNSHDVM+C6LV3sIWtSIEHkeR6AgN9wxUY+f/lF/xych64sAcxOUHtghNaiCA4yVn4E
 QUSkfG+qoz68FXMqGA+psYVkcPPxr/zJumV75MuNQZLBI5K6XBNdUguWV3K5xIT+G2IQHGC/9qz
 cH5Fq6yE5iHRaLarFlA==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b32697d cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=IuH4hWJJPPFG7NThT2EA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: -ZHYozr5dZmIYvVP1nOBCi25NB_Ps-RC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX0lT4SLt69rnF
 XziEIEG3m1dyRxPHlglx4ohVmvC3gNBkpxs3QJeK6EaTgqqwFNIGt63CuIEi1oZEAj4vSOj9Sug
 30zPPnf/e12L4NofVEUycOxo87KEN/o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

When the controller is in OTG mode with usb-role-switch and the initial
role is peripheral (role-switch-default-mode set to peripheral, or not
set), the role notifier never sees a transition at probe, so the
QSCRATCH VBUS override is not programmed until the gadget is started,
and the device gets no session-valid indication before that.

Enable the VBUS override once at probe, after the initial role has been
determined, when that role is USB_ROLE_DEVICE and either dr_mode is
"peripheral" or a usb-role-switch owns the role. This also covers the
dr_mode = "peripheral" case, which previously programmed the override on
its own, and shares the condition with the system resume restore. As
with the restore, it is skipped when the core is built host-only
(CONFIG_USB_DWC3_HOST), even for dr_mode = "peripheral". In OTG
mode without a role switch, for example when the role comes from extcon,
the real initial role is only known to the dwc3 core and this driver is
not notified, so the override is left off at probe as before; it is set
when the gadget starts.

Validated on SA8255P with an HS host attached: 20 unbind/bind and 20
suspend/resume iterations completed with no failures.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 91f4d638b0b0..1dc03be01379 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -1137,7 +1137,6 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 		qcom->current_role = USB_ROLE_HOST;
 	} else if (qcom->mode == USB_DR_MODE_PERIPHERAL) {
 		qcom->current_role = USB_ROLE_DEVICE;
-		dwc3_qcom_vbus_override_enable(qcom, true);
 	} else {
 		if ((device_property_read_bool(dev, "usb-role-switch")) &&
 		    (usb_get_role_switch_default_mode(dev) == USB_DR_MODE_HOST))
@@ -1146,6 +1145,15 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 			qcom->current_role = USB_ROLE_DEVICE;
 	}
 
+	/*
+	 * Force the VBUS valid indication to the PHYs in device mode. With
+	 * extcon, the initial state is applied inside dwc3_core_probe()
+	 * without notifying this driver, so in OTG mode the override is not
+	 * set up here unless a role switch owns the role.
+	 */
+	if (dwc3_qcom_vbus_override_wanted(qcom))
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
 
 	qcom->dwc.dev = dev;
-- 
2.34.1

