Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502155;
	b=5DAfFWLyk/NX+31Sfi6MpMAUzet5o2l0uFJpHS/axomqKNmtjLZmAcZsIg6d372W5doP
	 lz4UThYog+E2JSB6R+YciQ2BCpcwwNPfE/B0X5fLp3G6lRdlG+DjElKa5ucN6PLWTOTmE
	 mMUwLVMGJsDipmlIPOk0bgjVIbICkP51aZWiGcXKF/gV4ZHPtxRmOv4YEm+0RoLU7XWzA
	 ASUnfqBxFOVJxYvCudsYUz6u+JP6B5Q2b8/4uolCkRAuOUIylieMPzqC7qcJ7LX4hPzlZ
	 Af2B82eYnCWyG61GacRYApL38jDC6JGcFbLfmYeaG46csrt4QeZhtkYQncTED6t6rDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=;
	b=LPfOkSXQJh83qgdtbx8tyHynyE67w0qMsrZwp0Zu7jhyNpSOgyo5no+g33B6cjWaJKM6
	 Aoztn6Zv37RDzHwbYsHMKD3c8YjXE2ghOqHzVm5BZ2KylCzhT+8Xen1GNGI8GdPo+DC+p
	 lSd6lak2WVuhaZGVlUgpf9Y0RKeOZuxhLGW0q/c2iFdH37524MrLclcovcCpmwjJxhbrw
	 korMi/7oNnnrpOrD3HF6QHy9AnPd7Tn8EaXNTFWu6QMSQTxAVwKGCLM77I139ug9DZZM/
	 y7pZ3HNc2cWUtxvFgDwS6uCGlcuq0Ch8yroB8bqbs2EL0PTdOMnsTmAiryNSLzti72g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dB1Y/bUS";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Id6aDrJK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74057606A33D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74057606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dB1Y/bUS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Id6aDrJK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2m44071304
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=; b=dB1Y/bUSHZExxYwy
	GSOp5G5f/aq2ceLPbVLnaPz1PSSNX+1xFWOKUWYp0373q8ZiQpQbpwDNd9484xG/
	mCZIs6BYC7xBXEEZl8/GiCxSwh0EDwyQxC2l2Un7cR6MFoUol/8erKCLg6+BJIkH
	GXdxBoi57U2seSL1db2xXfcUkfqNs+Q/RsZxyIGnKkValHJQPlFkJ6PA4uavpCXt
	RLzskFfCtbM4YZRjK359WveSbNxcgZnl9wxstzZ80LGZD4erLpgwovahdMXUCGHJ
	g3fSgj/kzr2H7gk1AUz6iX3BDRqT3cgoRoVd/cV1hxznOXVFmzEARm5M7XZqWwwL
	7uNYmg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h4frj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:14 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923c287b30eso8466366d6.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502154; x=1798106954; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=;
        b=Id6aDrJKG4XoqJ5DM/gSgYhq87rMdN7H7wpm/rBYTYHMUQrVnUPIOu0NeozOIYO19G
         /7mu4CK+H3LxBs23SNoCUN5ZwSOw8jDqDRdAagXIKyu2vctg2Qz8krbsiXoZ1NULzQh4
         IIexfntioANUhoGjR3ba0yG5pcw92kof+LDZNu0G4kejgpH0yMEE/ojpYn+2IYE5a5qu
         Exq7gOM41hduCvtNwe/8UAkbOi+nsq/oD/0Cx9S7D0RePaqjYywsBXRSYY8NSzUJrLWU
         eJougLpMooHTZF1N10m5L8QSdVWRyrLiS+PZ1EzJ+1a1jyJsiVDk39dI88cPYfQ7o6fs
         r3sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502154; x=1798106954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=;
        b=zwWzAjwHA48I4sxRrILKjHK1K1fZRXc5RQbFDHNR/nMubOtEeCHJrsKNiSb1hoPVK3
         kS4MIpuqGAhi2WzdRtN0oXQpWkIZUYTK0YZ0YhTx0wHUKvQRQx1SQnjVOZqLwZc/0rsQ
         B2F+tG9KDDrOBsEGVDAj3u42JEOphMN9V5ECgzZ58C+z7o5R3EfZ/kboUz92tDpPW31b
         UmhSU0mNArxyX4MxmZuAbC3E3WX40pZtJw4ax2MVdAQv3Q4oqqxILHDAYGCs8xuChyIL
         a9wvtrhrTB4av8YWSQhCZNNSVX3M0OPKSdzP7kxhJIQ/WtXxRgd6TmXnL6/W7bv4IMrj
         dLgQ==
X-Forwarded-Encrypted: i=1; AL+hErEjYjpS7uiNcl0hvkRtABqP3Y4R50idQKzcmQKwTpxL+d9F1cgPWB/ealwUG1W4f++ymGNgnL+K+tRN@vger.kernel.org
X-Gm-Message-State: AB4q+uEHjq1Do6VXkR9AGxte92BA3nGCLiDXOTbMrMyrT/VHC7Jb1utn
	FDNBNeKmyIQtm3nkLptzRt5PWGPdv10OCCzCGxuyN4QKo2EziR4bzrdip+vAdIETHcYH/ft0UfI
	Qhu5d5yaYq4Y+Z9r+JHcUzSpWdJ5rPV2esgHE6ht6JE4ikyOmR6+lroN1DImg7oii
X-Gm-Gg: AZFdTZdkZnHEaNc2cN3mIqH9R50YUT3/ybSpUdxhKf7WJJap47lTTmWLYHBl67SU09n
	ZX5IuXCb3b6/2B8w4ilZj0eResVYZaZRZnpam752YezteYF9Vr0n414blsehEmjlKxtQqx1Cc02
	W1rLwZJBNESEafw27TbZVQrfO8FtawJHupBffq8C99q4FTywTQUPiszsAEOCmo9om/NpxNFHwX3
	Dp+QGaIH7BNYzJBJF6M83crX3LPMKNS8dAXG4qk34UhV0nO15j68+y8cO+/ZHPVuCB35vP7q3up
	I5wmOa39v7GWTxwnp0NFj5JuhwlYBwTfDDCMqpc46DMwwT6Oy9qZ/LpmSC5nT1ZP67tlVa6bv2y
	qdsLDsDLe3IIZLcFNEaL3pkrnFq98jcLvJ3PEfUmp480m3wUkQmSGNSCKb5Pn4L6UHqxpMcP3ds
	RL6h2ZmZzPofkUmQFSfNihgjHphKh6pHVLGTNyvHmQVCjbdEWU8QHllBiZP/R9ljKCey9yHuhK
X-Received: by 2002:a05:620a:199b:b0:949:7fc8:c71a with SMTP id af79cd13be357-94f0e883ff5mr200331785a.3.1797502153709;
        Thu, 17 Dec 2026 02:09:13 -0800 (PST)
X-Received: by 2002:a05:620a:199b:b0:949:7fc8:c71a with SMTP id af79cd13be357-94f0e883ff5mr200329185a.3.1797502153263;
        Thu, 17 Dec 2026 02:09:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:57 +0200
Subject: [PATCH v3 1/7] backlight: qcom-wled: fix string detection
 brightness on WLED5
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
Message-Id: <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4555;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=80a381R6+57qbn+NhL3zoQIJWdJcgYvFTBZoeej4jEA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TATt8WAtf7tr+MnVSVtFXTfaerXc3P1xoJL
 vk9wpnrbIiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wAAKCRCLPIo+Aiko
 1RGvCACgkld0/xEj0zLOv3UKuH80lHZxXB+vc6mXQoR2UDqT2XRF4Rjg+KaJAMlXH4X86eKAvL3
 BqIUePVFWvLLj/KFHKM3B8FqHS/vdiNErt+6/y4X6GZ0hFwR3GIW0sj1GYaK3V+Nu0fPfL82Zwc
 LKUDshV46AzVIYPRZOdhAYC5q6kdgf6FDGxvx7vHGv4dfnz6fGkzAa8viOUq+00pWPbfwib0juT
 4LU+WWipB5w3V7Zuj+LqB6nG2CWmZTRLL4ISuRLqb92vVisgmji+7vjz7KFL0r90/+jHl4pXKqx
 zbDsj86yRuIfMgogjkXOqi0uAapqzCwGdeCESfhIuiIeloTi
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXx+PZ0Z/JKaKi
 A7CJfsdEW+HKop4Ta9MiKi+et3IvxweD9SekIRuuvuD9YKNO6H3HHx5GKAGgRNPJuBbtJ86EpPT
 mfBLJ8yKQ7jgS61nAweVf7vK/11q23kXq40AWwRTnBGwNFpefcyQFoNLRveMIjNBNv46JFzoKwF
 OxHkCR13GTNX8Qy5j0YMEgYxaRgrBlrplCnzGNM+plZAlzWnFqlaFu3ZAZ7TEXoZN4G1qGIzFwA
 zo4lVN6VsMj9U5oTNJWaXBUCoZX1ixlG7m6z00pvTKicmu5JS3nJNbthUcWJ8eGA898DntTtwCe
 7kZJIjr8s/TyeILHQETAGfe9F91fn9sjKU5vOLRFBzK9n89uUiJRqk/fxEpu6QvL+mKDQFHIhbb
 otmOsXAoOcUeOXDcuUwPsJoaKcUGpd/2nR8bSK5z+eyCKtDWLYOPJD4W4+Wr78y3i3oNIEvCFPY
 uG6YzQ8gwFVbeqJrbeQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX7qNdHqvG/vjU
 r89o3KeIt+qwSk7KyVvmrrA1jnQG7yj4tTqyO7JiDSB1v52U89DHvzZsmJ6XTH4Mnr9RNIU4pSy
 dU8VurCjwAhwgE+dvtAX4t3EYgyWSGI=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23b4ca cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=hFKwaYh5mWT670dYNJEA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: HyTzLhTwJ1LmsnnGT4wZsUJeZmQwHT8Q
X-Proofpoint-GUID: HyTzLhTwJ1LmsnnGT4wZsUJeZmQwHT8Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The string detection sets the test brightness through
wled4_set_brightness(). On WLED5 that writes to unrelated registers and
the detection runs with whatever brightness has been programmed before.

Use the per-version callback. A WLED5 brightness write also only takes
effect once the module sync bit is toggled, which so far was done by
wled_update_status() alone. Toggle it in wled5_set_brightness() instead,
so that every caller of the callback gets the new value.

The detection runs at probe, before the brightness is read back, and
restores a brightness of 0. wled5_set_brightness() raised any value
below 0.1% to that limit, so the module would be left lit and the
backlight registered with that brightness instead of the default one.
Clamp only non-zero values, as wled4_set_brightness() does.

Fixes: 62a1d3f623ac ("backlight: qcom-wled: Add support for WLED5 peripheral that is present on PM8150L PMICs")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/video/backlight/qcom-wled.c | 58 ++++++++++++++++---------------------
 1 file changed, 25 insertions(+), 33 deletions(-)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index 6643ecc96576..27fe5203abcc 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -270,6 +270,24 @@ static int wled4_set_brightness(struct wled *wled, u16 brightness)
 	return 0;
 }
 
+static int wled5_mod_sync_toggle(struct wled *wled)
+{
+	int rc;
+	u8 val;
+
+	rc = regmap_update_bits(wled->regmap,
+				wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
+				WLED5_SINK_REG_SYNC_MASK, 0);
+	if (rc < 0)
+		return rc;
+
+	val = (wled->cfg.mod_sel == MOD_A) ? WLED5_SINK_REG_SYNC_MOD_A_BIT :
+					     WLED5_SINK_REG_SYNC_MOD_B_BIT;
+	return regmap_update_bits(wled->regmap,
+				  wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
+				  WLED5_SINK_REG_SYNC_MASK, val);
+}
+
 static int wled5_set_brightness(struct wled *wled, u16 brightness)
 {
 	int rc, offset;
@@ -277,7 +295,7 @@ static int wled5_set_brightness(struct wled *wled, u16 brightness)
 	__le16 v;
 
 	/* WLED5's lower limit is 0.1% */
-	if (brightness < low_limit)
+	if (brightness > 0 && brightness < low_limit)
 		brightness = low_limit;
 
 	v = cpu_to_le16(brightness & WLED5_SINK_REG_BRIGHT_MAX_15B);
@@ -288,7 +306,10 @@ static int wled5_set_brightness(struct wled *wled, u16 brightness)
 
 	rc = regmap_bulk_write(wled->regmap, wled->sink_addr + offset,
 			       &v, sizeof(v));
-	return rc;
+	if (rc < 0)
+		return rc;
+
+	return wled5_mod_sync_toggle(wled);
 }
 
 static int wled_read_brightness(struct wled *wled)
@@ -392,24 +413,6 @@ static int wled3_sync_toggle(struct wled *wled)
 	return rc;
 }
 
-static int wled5_mod_sync_toggle(struct wled *wled)
-{
-	int rc;
-	u8 val;
-
-	rc = regmap_update_bits(wled->regmap,
-				wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
-				WLED5_SINK_REG_SYNC_MASK, 0);
-	if (rc < 0)
-		return rc;
-
-	val = (wled->cfg.mod_sel == MOD_A) ? WLED5_SINK_REG_SYNC_MOD_A_BIT :
-					     WLED5_SINK_REG_SYNC_MOD_B_BIT;
-	return regmap_update_bits(wled->regmap,
-				  wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
-				  WLED5_SINK_REG_SYNC_MASK, val);
-}
-
 static int wled_ovp_fault_status(struct wled *wled, bool *fault_set)
 {
 	int rc;
@@ -495,17 +498,6 @@ static int wled_update_status(struct backlight_device *bl)
 				dev_err(wled->dev, "wled sync failed rc:%d\n", rc);
 				goto unlock_mutex;
 			}
-		} else {
-			/*
-			 * For WLED5 toggling the MOD_SYNC_BIT updates the
-			 * brightness
-			 */
-			rc = wled5_mod_sync_toggle(wled);
-			if (rc < 0) {
-				dev_err(wled->dev, "wled mod sync failed rc:%d\n",
-					rc);
-				goto unlock_mutex;
-			}
 		}
 	}
 
@@ -652,7 +644,7 @@ static void wled_auto_string_detection(struct wled *wled)
 	}
 
 	/* Set low brightness across all sinks */
-	rc = wled4_set_brightness(wled, AUTO_DETECT_BRIGHTNESS);
+	rc = wled->wled_set_brightness(wled, AUTO_DETECT_BRIGHTNESS);
 	if (rc < 0) {
 		dev_err(wled->dev, "Failed to set brightness for auto detection rc=%d\n",
 			rc);
@@ -792,7 +784,7 @@ static void wled_auto_string_detection(struct wled *wled)
 	}
 
 	/* Restore brightness */
-	rc = wled4_set_brightness(wled, wled->brightness);
+	rc = wled->wled_set_brightness(wled, wled->brightness);
 	if (rc < 0) {
 		dev_err(wled->dev, "Failed to set brightness after auto detection rc=%d\n",
 			rc);

-- 
2.47.3

