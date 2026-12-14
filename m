Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253913;
	b=tmZVCyWS4QDKdBLVTqk1tDo9OE+ZF5t/FsTIf7U/+ZOZ/+silC5sokpkoYnMWM14/0dE
	 p5IhT2U50w/Glh98HNGMCO4cbqexA5rYgtJnJLNx3bpVrRdeR5P6k5ASGza1fSwCXoVHm
	 BiZqm7rjn/ML8d4Grbr2ZDuCJm99VRoeSfdSqFZtOiP3J/kVjV4u0dkOKxuY1jRQvySW9
	 CufkmYpv4O/Hg+ax+NePwcRNHZ5+n+UgOvtFf02HUa42FlSP++s8sNQDGK9Xxsar66LZ6
	 jAlwn9aqsikQJK/gnwqY6+LUz/HC+dhzMN4mko3F5/xtvUYq3I6Y4QsJBymzPwIYVnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AHpX+CJt6Qss0GovwdS1md/dPY/v6rjd62cYF/cSrH8=;
	b=ljSBclhecCtfZwvuPsBTC8KlUlF+hi3njOMhZ4rs9n86VY6qM9TJq0Ndh5pcvVkCiDud
	 +amozBVNhC0jJ49AfjGi3UvZy0Kkdd45HflMVxK8uKFEJq57Fh+wERVgsnbVJLF0FO+7L
	 OJ72z1cm4a6Um5yWOFq/plvKqQfzX6EUTFOdKlCPaiQsJW981sxoDKVuGKX+KDu+M+ag1
	 WZ4bVfObLxq+Hy5MjytYK9R2uQkywPXL4lMxFD8MiBk1jU6Wg2qVqGgeHt2qywGnUpBQG
	 xeQSRsaxwPKqNxRLX4MuPKb0QehyiC2F8F87AkpuMSpolgP1j7jX9nE8vw3JV/NzsEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4R0fSJH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtvjJkti;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DD9606A692
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7DD9606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4R0fSJH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtvjJkti
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLlc3307680
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:11:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AHpX+CJt6Qss0GovwdS1md/dPY/v6rjd62cYF/cSrH8=; b=T4R0fSJH4MVUJ3ET
	nTWSRszE/XhzfwYat8/hU0lE+ooVpE+dUnXkckin9J0XNHU4RN7j3vYNO25nTXmN
	drgXx99Rk+90nufP1Opi1X3eHzlSwbcYSL/SoTkzmjPM5gqJ4gvrybLlAVX5xzqO
	gK80wd/JQctPlS8OKVxGY1p/zXliyNgAkJ2Z3TavNS/1IsNCc82vq0Qp5jowr7hn
	RXGAQKeGTIYYdZIHVs/oIwR1Q5fOKuQiGhfoFoIA3aUYkmmQuWnqI9EtAJk0UAXf
	uVq8XsCnWYjr92kidL/GovuYC7N2iE7lPBvD0Ird53hDxqL+t7trf8uL8un16orJ
	5zDD4Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98wxs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:11:51 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04580de55so17406585ad.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253911; x=1797858711; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHpX+CJt6Qss0GovwdS1md/dPY/v6rjd62cYF/cSrH8=;
        b=MtvjJkti6DeXkEJqIWeDb4mxKeR5XyWmAvhcA+bx04gCeSBgL0H7DXJ30iaTXQjVB/
         pY6Ix7wjoClMknNjZizBEn12w5kgaDFWeTJsoBp2Sn/PdlvLZ7MUG+SUNPBMFk7K33aM
         VDT+6IQ6JqbDtJXYA7DvcsnDLNviQg5padNSNprW21EVXU/cnP2hKICZ9RHNvRGWrLf+
         KsRwTBHTI4Qt9JqWlUM4JdW9S/9+GWq0rJ0d5b80Af1k0PNpXLrziDw+tUDvKW6X8tDz
         X93E6xrxhqAmVx1qglDonCMLPzujHuXIQCqVViKhei8iOVbl123FB18XYM7oGH4Ee2US
         RXMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253911; x=1797858711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AHpX+CJt6Qss0GovwdS1md/dPY/v6rjd62cYF/cSrH8=;
        b=DUZs7p5xuNbry9kGOuiYYSFNsFreP9ILmiT765i3UcaNCloN3sxm1ZYRTbhI0r1QmM
         8/ZmeOUHo2+pbeyKbhFOrzkOzmZhVNauxXjLp0DcjK6k8rxq7Pd/xf/pWNyt70mKm+m/
         Cg9jqrbVWXYRXsu0vNwzV8ohdbXAH4lTCBNRGnH70RjDUGFxdq0hT2JG30zSJYoftgNj
         tulJ9M5nSylcC0uRzMhtehnjSYnHlWHy4vgqRb+ZtPYmfTvZb6cy6je15NoOX0997rUe
         waVOtE5e0//QF1Fsc8RNS7cTpGPEeEFeMXsJCbO4UIfBtM13ETBL0oduVN+XoMor8Txp
         AAog==
X-Forwarded-Encrypted: i=1; AL+hErFJIPVg+AIxwb7lDgN7z3nz/fbDMm7uUSdhjz/x0qzAFdimd+sdgXry9S0M2fEUWtcCs6k4JkxgsBQ4@vger.kernel.org
X-Gm-Message-State: AB4q+uHEonj7bdGc6pHRannABpPWonn0UYuJ9FLtvZBWL+hIyp1pZQWz
	FXlTFk4RPOq7q4Y1u74sXzYA8yAKfefYWwu8rBW+1t8kTkhjkpXxesD4C3XNZ+6GXoai5fiRiiW
	p54DJHazVdmuPdR2KlAv3YV7IqinV8lmShgQSM5JE4fqMLGzwy4ufcwRydYTzy6FT
X-Gm-Gg: AZFdTZdjfzyffhCtrUj14szRzQXLPGnc1bASt0TtppjMnE/0KGu0qO1Kctm76gU62xe
	v0MRHw/uTMSty6GjyNb3Thm9daaXW9s/DwhQZYf1GWpPbag/lTj4yj5AoW9G2z2JSRgWM3VOcz4
	uWIBjNj67l3GrCxfnM7EgQjT1SSSaVjFkEXvpolzeAeLyNr9xSV86UpAAjvxbLGbUoE5fWYLEOz
	d4KhY5drU7MPOxpvyrQHpwQc7zLfq24mPpvSZLwNV6WBQMssNFvVUi2EPcEwf46bogRNbgYmTXp
	ECA3VUmhq6Stg9klposIAdD/Aml9rwlRuVgpIvjQ/hW7BrFzKTxAbbDK4j3uNbl2aQYwDHXUyyU
	/9p8sFwia6qHlwEvS3m06M9axuZB1tX5rD4E5We2KUrQXayHfY693jP2/Nm5e9OBLmveSwOqAXa
	cDOr28ifG2rvNIDgrjOUEk6ISiw4isvyH8XJI2kgsRteWp7aPiS/aGLGU9rTzQ8g==
X-Received: by 2002:a17:902:e5c3:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f4a93dfb77mr50155185ad.37.1797253911379;
        Mon, 14 Dec 2026 05:11:51 -0800 (PST)
X-Received: by 2002:a17:902:e5c3:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f4a93dfb77mr50154805ad.37.1797253910916;
        Mon, 14 Dec 2026 05:11:50 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb82e0sm44648095ad.74.2026.12.14.05.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:11:50 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:41:02 +0530
Subject: [PATCH v5 4/4] remoteproc: qcom: pas: Add Glymur OOBMSS PAS
 parameters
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
Message-Id: <20261214-oob-support-glymur-v5-4-7099b03ecc9b@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
In-Reply-To: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253889; l=2115;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=cjXipNxg73IuKSeIFEXmN/cOi5Zj78a25Vr7OkF++Vs=;
 b=DbPbd6ouRawYR0uw8Wu8Wupi9hUmFZA2/k5R5KJNzn3qUtM3GCmSwh8aBP8CjZhdGV77r0uUa
 X+ThxcSPRawCQbmMHOA5L2nBS9aU//BT2UH5fQdcEISW0Zd74Bq+vzn
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1feb18 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=PB0afdDVj_GKkQGSUhQA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: qlOWD_RYLV4EksmCML1FCeWXYiIsS_dB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX/ZFDTuzzgc/h
 FsO2JyeGj78mN3YBr3b9GWRUhPqMOE0GXp7rh5ckWU94JkYKjgil6gLlR8mF8dn4+qvyPMf8NK6
 ew001FvlU0t0+sjiOL6QNc4YoQqyDGmcjYir8J1FB8r7y0D8X6ZlQ/Ufx9vggXq0baL+1QAE8CN
 XYj3BEJzvhaWm79R9pZ/PCCh8Wfj9AMUDUAIats/84XFHJd8IrQ7e3C3xF6ZwHSG0YcxQoz+iX/
 f2VpPv5uM5XTRJml8KtjzKNHz0oLWovi7uNphiPt4iMcK30da7YxEJGhLobwD6gBbQZjwkIieVJ
 3Ro5+OskRdPIod3H4m4/CrlO+Hf8IMdrZTsTSkzIprEcv+m9yggGOSUeuHd2NJqcbFGDxZABmb5
 r4MYaqtUwYBT3KsPOl3yBSzo6I4USV2h4KIHjHO74bjCDfI1cu52KqDVuiSnZn1lj3Plp1VEInl
 QfDqakU+oAulMp+esjQ==
X-Proofpoint-ORIG-GUID: qlOWD_RYLV4EksmCML1FCeWXYiIsS_dB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXwPRvb5DbkaMp
 n346HXo6/gJluLT/UejVK4eg5HIk90PCAHwnUwsHEB4Yh6Al7gs/uSaCa+txiL+T9KwRkZMxcNz
 j1ZK8BdZeE7qSuZJtvzOR/P/aApSiZ4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

The OOBMSS consists of separate OOB-TEE and OOB-NS Zephyr subsystems,
each with its own firmware, DTB, and dedicated PAS ID. Add support for
the OOBMSS PAS loader on Glymur platforms.

Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 3600c33151bd..2198965feb8c 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -2211,6 +2211,30 @@ static const struct qcom_pas_data kaanapali_soccp_resource = {
 	.early_boot = true,
 };
 
+static const struct qcom_pas_data glymur_oobmss_resource = {
+	.crash_reason_smem = 669,
+	.firmware_name = "oobmss_tee.mbn",
+	.dtb_firmware_name = "oobmss_qc_dtb.mbn",
+	.secondary_firmware_name = "oobmss_ns.mbn",
+	.secondary_dtb_firmware_name = "oobmss_oem_dtb.mbn",
+	.pas_id = 0x42,
+	.dtb_pas_id = 0x43,
+	.secondary_pas_id = 0x44,
+	.secondary_dtb_pas_id = 0x45,
+	.proxy_pd_names = (char *[]){
+		"cx",
+		"mx",
+		NULL
+	},
+	.ssr_name = "oobmss",
+	.sysmon_name = "oobmss",
+	.ssctl_id = 0x21,
+	.auto_boot = true,
+	.early_boot = true,
+	.needs_tzmem = true,
+	.decrypt_shutdown = true,
+};
+
 static const struct qcom_pas_data glymur_soccp_resource = {
 	.crash_reason_smem = 656,
 	.firmware_name = "soccp.mbn",
@@ -2284,6 +2308,7 @@ static const struct qcom_pas_data eliza_cdsp_resource = {
 static const struct of_device_id qcom_pas_of_match[] = {
 	{ .compatible = "qcom,eliza-adsp-pas", .data = &sm8550_adsp_resource },
 	{ .compatible = "qcom,eliza-cdsp-pas", .data = &eliza_cdsp_resource },
+	{ .compatible = "qcom,glymur-oobmss-pas", .data = &glymur_oobmss_resource },
 	{ .compatible = "qcom,glymur-soccp-pas", .data = &glymur_soccp_resource },
 	{ .compatible = "qcom,hawi-cdsp-pas", .data = &hawi_cdsp_resource },
 	{ .compatible = "qcom,kaanapali-soccp-pas", .data = &kaanapali_soccp_resource },

-- 
2.34.1

