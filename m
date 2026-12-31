Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728854;
	b=gAWS5MiXYsYQOO2l+2TJXQFGclYoER8/F0GwUDI7EUjH+6Rp53Rymix0lvCiBwaGosYK
	 NtSv861NDZlED7Ue0oK/w1zttG/duigA/Q0FNT2TwfVpLOzKZ1CoPSXhAkdbCGy8z7LfU
	 RHKo/97XC5D6TCUjbaNPttlNyn3eXsFTMTdC4KJRKPdVOAR/vqF68egDUkWnUxOePgF97
	 4jcnic8ZjfbmiauAl/BhswCSaalamlnkbBOjkSNuMJr/v+2topznhTD8sIA+/cl8MlaQf
	 IhDcdhIq3zNKCc+c8Xmsjs+G9oU3q8EthdHcujlAS9Hxuws0hoOHz9KTtUDbIqK2qbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+ZRwu8nIyHftfdB4VpoSyin/IivMC7pF4wKIhO9wfQs=;
	b=B7cY11OFkI1asPW9XSXq57L2GnsrKfvcOst7077tPZllyMGeCXnFmI9QMUOsOxNOXZIe
	 +lzFhq5RfNKC/CvIG/3/6Ju79saDmtceguKhZR21bKBVoKVkfgX4Kh7n9Nq1x4+tBTtAX
	 mKDMNOsI9anOAEXQsSSRzAYj85oTywfFyhloCi9RX8mDGtXxHoEV8NkHlQdtWrKPt/z5W
	 B6PSKAEsUYrmUQrW3RSRU2d1bHBnUnfX8d78eqfBc/2rGhLaJiMm+RGKSh4lBpBDIvHqi
	 5sNcWkf7zvwCLBa99mf6ud1/1xmncjOMngRBu4sJyNkU3YZDoxC92Ksc9rCvPw6pQkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RANadh1V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HE7JIpVc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C1C606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41C1C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RANadh1V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HE7JIpVc
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVDVOj91872369
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+ZRwu8nIyHftfdB4VpoSyin/IivMC7pF4wKIhO9wfQs=; b=RANadh1VVoVM5eIM
	8fTd/2tevbmWKQiphdopZ+sF5AqWaJzeG0FmnP1x4IOXzEmty7+xenQca0A0RqhV
	MY7GFsBiYnc11V5dL2L2LZ5/5M9j/U6n/YUcyhDT/z0o4osJXtBYepthdznNetZO
	HC6Rfp0ZLingOGB4HPUc88t6NWQWCzlWkTgo6J3WNTyVbD+1MNo1KaZ8R9rxmOGo
	A9f3ESwThOnQJJs/hN+UaqNfpLIy+kabUpgMDrL6Hj79IHGpqhk+ycrcxmVeQj/4
	NVnezpUGmj4sBCk8DmQmRa8HzjoQHDPzaTLmPVU5rj/NnhhCENsXjFworu4m6c3F
	QxBuqQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwr0kr60n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-952cd9b0194so1598033685a.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 06:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798728852; x=1799333652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ZRwu8nIyHftfdB4VpoSyin/IivMC7pF4wKIhO9wfQs=;
        b=HE7JIpVcyNr3ApG9uxV4EvI/6qxzRtxEYFKChwpFEjnUlxkgq1Am4tFWvlgKJbIuFT
         LuHG/7JH19R8seb1Z0KINICZ/9Vadr5C5Enjr3YZI9j8TZIGUZUfAq8ndTPzr02XkPWF
         u9hg8tjsQpA5F0U0jJuezPi4yooAiCzfJuPKAlrI1ysPAvfdw/yoo4DmKoQGUTyfmlUj
         SXAhkHT0e3PPMAaWFTyGvWdbdFYmHgl2FRbvPODGdp1vYIe5H64WeBctmxwWGvRUOMaY
         44FKFx5DKgRFc2lp5xZEMsZXH2xwr/YuDpJZLy98g72tAnJWa3jjrk268gJaTmq25hUk
         QtPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728852; x=1799333652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZRwu8nIyHftfdB4VpoSyin/IivMC7pF4wKIhO9wfQs=;
        b=nH2G7esusnZEFvEyRhoVuvItm6g7nkH0ZMxQFOY45WBlOMHzCDBiW25DBV9D5LpvGm
         kzu+Wjgzi6TRHjgsdkgnCjwj6PITww+ZRzEmvLDiy8SUouuy3nVM/qloObLKXUwowZcb
         NFmAFqeCF5QH6opm3ps31gkc7ifeO+wzTdMdYPkMmWOHMbvnKJAOZp/ZjnJk8++pQfYe
         yRUsFykv3V5s95KNk79lruHs8E5sBnt8WRlGWbTm+ZNzt8W7DheX4JnkxTMVip97x/H3
         ELuXgEsh8q9KPMqiohc0ILNnJcD9okps3AXrC8E6//sVeyqvtw70wgW0wXUjdWC7sex7
         Yb3A==
X-Forwarded-Encrypted: i=1; AL+hErHfH5FM40A1pAC3cI5cX8NCEKVxNgIfNA1CuWQ9Jbv+ogYio+MGS/VLms777Z+5eP7zD9cnhK7ACLZB@vger.kernel.org
X-Gm-Message-State: AB4q+uE/orMNU10/b4NYZ8Rb3TCo00nxRK2xuIdCGhxo0W7zD5mIg1n2
	ob2dk7icSs2kIQnalGplOvzs5KG3RZp2doX7gDsVs4Nh27sZAxFn+4TFszgHwT/evnykXUT4VcM
	JkQW+Vn0UOl485Wc1EFK1JXdg7hz2RNuIRPYXcR2MkaluyR43e/l7NdPAiaXGPJBH
X-Gm-Gg: AZFdTZcbVoJ3QERnL7EV337RnE6frhxmZvb+OQkikUO5bQW30W9YVYXbSUSQi6p+z52
	d+UHuRxCmupNh9Bu9aPQC5Pe1gn0Au9kkpPrkLlxW+DU10rR3CXdXcLSXTJiHf+zwz11a9Q3jd/
	OIbNiKUvc+3uPQJAmETvMNYj2b8JeqT7F+itLX2OR+UYsKKNkcyklfccPT+DXD+s1C9aSvWPpLg
	bmxS4GVzjWpjUq2CsKSOZoleXti/zDP2MZxBW7aPmWi/r/WLIGgobvUsGyksnFybOYA3MpoaKA1
	bMpIZYR4cSMexibp+yio+oX1mZ0uFXHMcq6RnIqYFDC3ZpLSOzzEJgTrspTRdBedFH1P8C+oUHB
	Akg12Yp9e7rhAmZtjRhFnN7JPjv9A9CIvEqduux6QsX7rHb1hklFKAB1ebv9MnF63QVWbEVVwUr
	Bi4jR4SvKs0jR9M/Ec5gqIh1XDGPUvVno/EJ0ItLAUbNVY2sX0tD7kqyAlr1qnFdUYHASwb/Hw
X-Received: by 2002:a05:620a:448c:b0:94e:160d:f5c with SMTP id af79cd13be357-9562d656553mr5371523785a.77.1798728852357;
        Thu, 31 Dec 2026 06:54:12 -0800 (PST)
X-Received: by 2002:a05:620a:448c:b0:94e:160d:f5c with SMTP id af79cd13be357-9562d656553mr5371520285a.77.1798728851888;
        Thu, 31 Dec 2026 06:54:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58426571fa.26.2026.12.31.06.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:54:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:53:54 +0200
Subject: [PATCH v3 4/4] usb: chipidea: host: calibrate the PHY after
 starting the host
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
Message-Id: <20261231-msm8974-hsic-chipidea-v3-4-dcf4819fa96f@oss.qualcomm.com>
References: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3075;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=c36WBLioyxU3dZt3lEqWeaJ8FRtacyxEIhh3wERNKdg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNmyIuAdDLIhYiWr89jf4pGXjo08uh3D2yvpBe
 JYBpXY6kwCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZsiAAKCRCLPIo+Aiko
 1dhaB/4sgiB1jTMa4PzR1QtgTW9nEilooAzslmBqEwucaoUtcRKPrHL2lO1NWqf6YE4OHo373OS
 Z0CC5itEDcbvH7F/hnjeNfePp2ILIOUdYZfb/jUjTHdaFVIZ6Qc7pbgN7z0lz5ml1dPqcj+/NQ8
 irpPEG20Jl91hibkh2w5BfPP9/xmXLguYaPHLy3Nl3cDr0d7cBGtjeqWlOlAp8feFDFM/X1pJ3R
 deRTknlotDyywmx+6HhOswId7cHGHLnc1hlVrj/TdntzaoNjMfcod62t+zVRwXuvAB9XayuCMKb
 OQwUw8iehIW8Mrhl4Jrht6wi0w2rDDeeFuBIDtkXhqJJloRM
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfXz7eTCCwQ1M6v
 ILkP9fBCUFB/z5MNOg1/k+3LF7UIe7Ehc8+5zaBDzkwQvAFI3jBMkW8HpP/MkHvlsL0H47ugm5i
 8RNLaVobu1xVB8f5QJ3a0+xxzzAMXWd50Z0j4cc9HC2oG8vb5QzbZxEbQcIWRZoGNqTwnKlY0MD
 37uotT+rhe3uQntOGaf+6mbdLijO2aDwcJL9fiwMGt0sEiQpdH851uPwAZY9nwrT9qPIbkvEsih
 Og+b7UfZEuJVXUKif7z69WTh4CCyQSw04+EhNuBJAjGi1YG5iskbS6RgyzBVrElHz+BC5bMYVT2
 P40EAJNpuholQAagIB7hTHXEx9Yhdrikj2r8u2JkhKmfQ3MxjQusPpPn+XCCupeLmX3g/FS5ik1
 GRE6Mqhiu2j2PO3V2hUxoY0LApTOkiPaTBExqHkLaEe/ElL65KrIDed4xNo5PccBJt04OA7M0hk
 XL+mXydsOr3gDyPzfgQ==
X-Proofpoint-ORIG-GUID: -WNH__aaC21FCdhZK9pD--zuXZyy3y6J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX9UatH/gXl14G
 Cz/B0oEpwpQb2CrP9gnVrYxoGdMf24sOh424JPyzeiocZt6rwaqXOa0fI/Ib3csr9jwIeBec1un
 YvkceQ+26BNwW8N+1P/yHtUHc58Z4mo=
X-Authority-Analysis: v=2.4 cv=Pp0G/AM3 c=1 sm=1 tr=0 ts=6b366c95 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=EyNmPO6x0ndnF80bqTEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: -WNH__aaC21FCdhZK9pD--zuXZyy3y6J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310059

Some PHYs need a final programming step after the host controller is
up: the Qualcomm HSIC PHY latches the device connect at the moment
HSIC mode is engaged, so that write must happen with the root port
already running, or an already-connected HSIC device (the strobe/data
lines have no hotplug) is never seen. The generic PHY framework
provides phy_calibrate() for exactly this kind of post-init fixup, and
the USB HCD core calls it for the root hub PHYs it manages. The
chipidea host manages its PHY itself (skip_phy_initialization), so the
PHY is never calibrated, leaving no place for such PHY work.

Call phy_calibrate() once the HCD has been added. As usb_add_hcd() does
for the root hub PHYs, treat a calibration failure as fatal and remove
the HCD again. PHYs without a calibrate op are unaffected.

The calibration is not repeated after the controller has lost power in
system suspend: calibrating again does not bring back an HSIC device,
which signals its connect only when it comes out of reset. Resume
support is left for the system and runtime PM support of the glue.

Acked-by: Peter Chen <peter.chen@kernel.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/chipidea/host.c | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/usb/chipidea/host.c b/drivers/usb/chipidea/host.c
index 3862aebccb23..840c0ce6e9c4 100644
--- a/drivers/usb/chipidea/host.c
+++ b/drivers/usb/chipidea/host.c
@@ -15,6 +15,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/string_choices.h>
 #include <linux/pinctrl/consumer.h>
+#include <linux/phy/phy.h>
 
 #include "../host/ehci.h"
 
@@ -122,6 +123,7 @@ static int host_start(struct ci_hdrc *ci)
 	struct usb_hcd *hcd;
 	struct ehci_hcd *ehci;
 	struct ehci_ci_priv *priv;
+	struct usb_otg *otg = &ci->otg;
 	int ret;
 
 	if (usb_disabled())
@@ -180,21 +182,26 @@ static int host_start(struct ci_hdrc *ci)
 	if (ret) {
 		ci->hcd = NULL;
 		goto disable_reg;
-	} else {
-		struct usb_otg *otg = &ci->otg;
+	}
 
-		if (ci_otg_is_fsm_mode(ci)) {
-			otg->host = &hcd->self;
-			hcd->self.otg_port = 1;
-		}
+	ret = phy_calibrate(ci->phy);
+	if (ret) {
+		dev_err(ci->dev, "failed to calibrate the PHY: %d\n", ret);
+		usb_remove_hcd(hcd);
+		ci->hcd = NULL;
+		goto disable_reg;
+	}
 
-		if (ci->platdata->notify_event &&
-			(ci->platdata->flags & CI_HDRC_IMX_IS_HSIC))
-			ci->platdata->notify_event
-				(ci, CI_HDRC_IMX_HSIC_ACTIVE_EVENT);
+	if (ci_otg_is_fsm_mode(ci)) {
+		otg->host = &hcd->self;
+		hcd->self.otg_port = 1;
 	}
 
-	return ret;
+	if (ci->platdata->notify_event &&
+	    (ci->platdata->flags & CI_HDRC_IMX_IS_HSIC))
+		ci->platdata->notify_event(ci, CI_HDRC_IMX_HSIC_ACTIVE_EVENT);
+
+	return 0;
 
 disable_reg:
 	if (ci->platdata->reg_vbus && !ci_otg_is_fsm_mode(ci) &&

-- 
2.47.3

