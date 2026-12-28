Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465907;
	b=G3vC5pbecO2Pm6TI062DUfxmbJqGJT+z1Bcuhz4aeEJQ5T48cVyr+Wd9ID/QbtbAPcSv
	 aNzdruvlCkbzqPtqybKMgX26TQKgfBVAbBsTsR4usecobgex/Rh1qPQILiip/48Emcuml
	 8p+a6u14OjBw+n58q9sm4iwtvs5FqEdREnTMfFc2GOeltAwcV0FtfF0NyFmuY/R/fTvcK
	 U+TRZPySUOpki/ZAXDWP6xundVGAtDyH4DjpUwywDs8uLX42t0RjN+1RtI61/22nNmQnY
	 X6K9h7N0ylAyqf2H+luCpc4Wo/WW7aa6Rhrw0eIgSYblSrHHugmTQgxdCjbJCiyd3bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VZQWsayO7f5ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=;
	b=VBHrdw6lZiWrBtr791AQH/yaoRAKK/IFPAimGNBg94uCQzGR2AOPTDzHFUqtbo/IbTm6
	 fyoI5LlGFEMtrCN3ZGuiwTs/15rHEPhwNlzrfLLBGi/buXq+KiDyeUYTCCS9QWf7gTHMU
	 /3v0rbllbTBUl5ZSlbbhFrTERAfimYTtP6Ki0HwhzqkKLzgOgeSLyJq+bD8JpAkpTbV2h
	 Wn5hprrckbE0MjJgdoRuD0tVhiw7sswTOz8ZtjmkTy8Czr3Kr9vsKM/kLVQfB38pVLqlJ
	 5UoqfCQNOOwYUmsJT0x1/wODy7pIKYNT2qVneK7yXbBC3CdIL0GxKboiRInv2JaHyNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GvvpLzBR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2qZ+0B6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0275F606A69A
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0275F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GvvpLzBR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2qZ+0B6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpFsv3771124
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VZQWsayO7f5
	ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=; b=GvvpLzBRhCxecIKFVeCetRJAraQ
	P5WZ6ltbLmngKwdYg1vxJsfyVqbemlxjJrW9xX8A5PfgOdBCooltopkA+vF4OsFf
	cjU/DdzZg9vzbxFZA0PIp8mz3NbbtuEXxLkFP9hP+14013GkrVCQJE37tiP+N3bu
	arpbryCIQkhV26quyOwGFF5GzFHgzcsaEeBLQq8LWGqRdrYnmI/PmCpnqaqXqA+n
	nuLpw4UeGDvaoOPoA9CMrnjt6JjBtE1D3dblxOtBZVSPTZ5kOZAHikIChgvfdQw1
	MPUrQ3JrQVS2oEoKwBp1gVKyKnVjc301RXdKXy9BWZ4CPWbJLHldJKsXuEg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrngya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:46 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbf18761e5so3240059a91.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465906; x=1799070706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZQWsayO7f5ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=;
        b=W2qZ+0B6qsUcaSMDipMLbq+fvn0BbxfVHQjFmVWaMvlAwK1Ll6qz9Ia5v3YmEneQmY
         ePXPiu+qwh+VNsKblqmt4Vn0FvtL7VbEVxBV1XTbjpuVjhpS3ZffHw6FrEmFjO00OQ6i
         yNjwmajJ9/4WJWbkxWduowZ00VglgghhbGAxA65S02dLfDaHoBFG6Cies10cvYL6fMmN
         wTXCS49pGfGtjZyx98okjpYrybUoc/Zi7w6bDsnfl+AHLs1szauuqX7o8Z6iDIfacLZ1
         okDOXO9PtTLZPcaxxN1SZXIWKYsUSohZoF3JI6hV2S5NOzSBczBWhAWmGhS/O2v3CkYL
         2+fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465906; x=1799070706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VZQWsayO7f5ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=;
        b=Bg9ZcHkxbFnWuQiDdVitSUq274r5Gsg88BAJyihsCQm/aQJL6qXSi5CQQmzvy8dzNV
         f2PnoxnqWI4gJV9hAf/5refsNKnLv6PqN810KVV8a2fSKgT/bwkUY+W2swsl6aDJ46ms
         wgsGgEd7rDB0wX91NQhzAAXyjKS7VZ0iOtiJBq1pRPXBeSAywclNnnZYGS9VYGSMn7yW
         qzdcXKR8kSoTG0FggnDdDBTQmv7Xw+wCNfk9lhfLeFQ3Oup1nkb9jS+aqtQCMeUOhizo
         cvtLCC+nADAKCu+9S4U/iATD8ru6ZquxFIeIc3RTRffXfPdoEaGsPo89gD36CNZ+tIrO
         chJg==
X-Forwarded-Encrypted: i=1; AL+hErE/Fif1s/ap1om3DCMXPC1Hjpl+tvG5ItMvOC+JfbnGEJzp/OnLIdhf79s0a89Rb5sB3hU6lyCwWSd8@vger.kernel.org
X-Gm-Message-State: AB4q+uFuC2GpbhpA6fMc0eROhcqTBpoDqf4saiP28BRMGnuY8CPSPXTi
	afmWsvUkZtyE9fAdw59krDBJQubF5kgo9wlPE8d7I0oWmYbJ4wjkhXrJYRWRGu+6ydEwq9raikX
	Q3ifnSVkH7AYMJTbwPD2rnCkWM4vbMQqb6gEPoLKLNw44GqIX0s4HURqv9zM16Ukf
X-Gm-Gg: AZFdTZffWLywejpUhwIaZjNr/ezVgDU4GfbH2o2wp0A/S5cSEamXFa3mYPUTtX/T75x
	VLaXo60eP6q3HRJwW1rzazz+lJPwBZLH9VNOegF+XLGR8e2gWTHsZj/mxfgY8JjtxP0WMMDE963
	7Z0rAccCYikVzMhjc/xxWj1//YlKSVBGh95dbu72xBzmc2rtGZ4fWAfS2jyZQFU1S9yHNFkQwRc
	pAkRUcEEJ2fXojB2btq9pbnQ6PieR/IYTfnBFb03O03ifmquQC1ItIrYviYHIRMe2zsTnaw2x7v
	uuMttjeAu1mUGFPdsF2p8p+nq48QXvOdku87DTAiq5lFg9Xf/go23cRD8c3IhXCI5hpy083dqdX
	WoOiKtmoPPSwzj+re5i1KlAtUXYgnlI6qB7w3aR7KKhdhsUPzGC94pN9qZYQjCul8zf/C0ogg/0
	4aeiIxkUnXxKntG8I=
X-Received: by 2002:a17:90b:3851:b0:3bb:884c:a563 with SMTP id 98e67ed59e1d1-3bbbaeb4882mr16118126a91.1.1798465905607;
        Mon, 28 Dec 2026 05:51:45 -0800 (PST)
X-Received: by 2002:a17:90b:3851:b0:3bb:884c:a563 with SMTP id 98e67ed59e1d1-3bbbaeb4882mr16118100a91.1.1798465905069;
        Mon, 28 Dec 2026 05:51:45 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:44 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
Subject: [PATCH v7 4/6] usb: dwc3: qcom: Restore VBUS override after system resume
Date: Mon, 28 Dec 2026 19:21:13 +0530
Message-Id: <20261228135115.2721732-5-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b326972 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=RQiSzOUphahMK7gFWXwA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: rl3vCHif-si8sO29chFxcf49EKHA6hk3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX+AtNKywU7y5k
 n0yRAilVl6NMr9owSJ9O7RwsAzIIGnPdoFo0NrVtcz63GgLE88MZ7B/Bm/2HE84TiOm/VvkNcAT
 DmaMZXAkRnj/6k0J6AHzTFlAIioodlQ=
X-Proofpoint-ORIG-GUID: rl3vCHif-si8sO29chFxcf49EKHA6hk3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX7ZavbxDq5th+
 ez3sGGYdn+HsiY4wZi99rIViE5z2x6kN1wU8JD10oPtkxWIr2/EPiZlI/WqmhMlc6GzjLRdN0II
 xvLI+QGdtYZyk3ej+UVpX9RbQSZJs+zZ7zIPcMYkZqhxWgZ4JZGEIgogVsnFfidSZh6O5+nLzKs
 YD3qQFHVpRif/sNIIuA+vUgs/3di72MQMbu82xxBhiYXYK+SzNVppCy456W3vLTpFLmJ0VZqiTv
 lOm1A/F8W8rrv3f1pFX5YXjbt8XYibyYHZg7ZisZom8bondsz4boC9QNKn4tXhJzZscidd7yWRR
 4TxFqXpqGZHuQecJFQ7VYTaitspRW+6Cn+jvpNjJYEvd3s4iWZktlpH2Oj9MSbG05trNxX1lx6f
 CxrhGKcIayq+AL1EFUsH3UAA3R2KjB1mjPkXs/R2lvX0uVvPl9LOk2Xciyy/fwkreIbXmWZxzRW
 QVeeXVOrZh0FlNHVrhw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

The controller reset on system resume returns the Qscratch registers to
their power-on defaults, which clears the VBUS valid override that was
set up for device mode. Until the gadget is started again, the PHYs no
longer see VBUS as valid while the role is still device.

Restore the override right after the reset so that Qscratch matches the
current role again before the core is reinitialized. Do it only when
the override is wanted for device mode: the role is device, the core is
not built host-only, and either dr_mode is "peripheral" or a
usb-role-switch owns the role. In host mode, or with no role set, it
stays off. Put the condition in a helper, which a later patch also uses
at probe.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index e310d6c9a3a4..a3437d44299d 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -140,6 +140,26 @@ static void dwc3_qcom_vbus_override_enable(struct dwc3_qcom *qcom, bool enable)
 	}
 }
 
+/*
+ * Whether the VBUS valid override is to be forced on while this driver
+ * owns the role. In OTG mode only do so when a role switch owns the role.
+ * Roles set by other sources (e.g. extcon) are not tracked here, as the
+ * initial state is applied by the core without notifying this driver. Never
+ * do so when the core is built host-only.
+ */
+static bool dwc3_qcom_vbus_override_wanted(struct dwc3_qcom *qcom)
+{
+	if (IS_ENABLED(CONFIG_USB_DWC3_HOST))
+		return false;
+
+	if (READ_ONCE(qcom->current_role) != USB_ROLE_DEVICE)
+		return false;
+
+	return qcom->mode == USB_DR_MODE_PERIPHERAL ||
+	       (IS_ENABLED(CONFIG_USB_ROLE_SWITCH) &&
+		device_property_read_bool(qcom->dev, "usb-role-switch"));
+}
+
 static int dwc3_qcom_interconnect_enable(struct dwc3_qcom *qcom)
 {
 	int ret;
@@ -498,6 +518,13 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
 	}
 
+	/*
+	 * The reset above returned Qscratch to its power-on defaults, so
+	 * restore the VBUS valid override set up for device mode.
+	 */
+	if (qcom->state_lost && dwc3_qcom_vbus_override_wanted(qcom))
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->state_lost = false;
 	qcom->is_suspended = false;
 
@@ -717,7 +744,7 @@ static void dwc3_qcom_set_role_notifier(struct dwc3 *dwc, enum usb_role next_rol
 	pm_runtime_put_sync(qcom->dev);
 
 	/* Role changes are serialized by dwc->mutex in drd_work */
-	qcom->current_role = next_role;
+	WRITE_ONCE(qcom->current_role, next_role);
 }
 
 static void dwc3_qcom_run_stop_notifier(struct dwc3 *dwc, bool is_on)
-- 
2.34.1

