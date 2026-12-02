Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205668;
	b=q2MZvfzHZ0X/KBoaEX+8WTGzV1S49njoJ7XQkmnSDrJY94jsmvRugAE34h8vzy7yxbz1
	 LItaoqJinY3sFjlmE3i30owUUM9yhyxpar7UkTvgkOZhEoG2Ge5NU0OpMQbLlpN8tN+Aw
	 vnwjrRf+KabtAAMR6BSEYRdYOQPzWRCvul8X9JpiyGPGJOR4rRkZrZ8xBDV+XhTBxaViU
	 mTQRJv0YWQ7XHP75FKNruiPhXU+zEpSUoWctlNZUs2jfl0YfyLfEh1JXuK97A9L6RXdyq
	 uTRGBqGBqI4Kk0cYdNgSPl9ZMwWxy7bJjTOLKUGX6HHhKcLRA7Anq5or7qRPpA11G9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=laZDowSIg7Uot8mV3L36S9+dlW+OUpw0iPCIf7Hfh2s=;
	b=sOAiCQYiPal/H53Yw+nu0poHkO6fcDzdX/9OPAMhW3zmM6icpgUvWc4o/cCHum3M8TE8
	 Apl2jfVMMiLF9AFIezE60HagvF/RLjma5rsgnytsi0m9QO1rX8+ICjNI5CHTImAg3fjnY
	 rXjyss1Kn0A9zafFb0DwF59uNnm3jwPy+W+bnL+reFPJYF+7Mwm9EomfD10zCaf2B4l6D
	 VEg+5kDuzsoIwuEsTszJvVu5oK+wh8MHC2dO1vFilRrn7CTgxCZyC1/SrUStWQwYsTUhA
	 JE3+UI/zEJwuo1PdbaD3lmeA5ul+JrD3Ruzh4VrVvQMbfxR3oEEE2RR8d6I/hKTYjrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WABb9APi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gxc4WM5Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BB7606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25BB7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WABb9APi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gxc4WM5Y
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pe0T4111526
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:01:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	laZDowSIg7Uot8mV3L36S9+dlW+OUpw0iPCIf7Hfh2s=; b=WABb9APiuVqIQyaK
	avlfXFHH6wE9tmjX3vbQshIDpnYg5NFWXUxxIixsrWd11rTBizB2GGkOaUMqfIoM
	vUiNtjETyOYzOz7B/3s/VeGRkYx45K0nV1rM2IHk0o6Bcn9L9Kiajlcjio/13i18
	1x5H+x1sRJDQCqsab2cBR73KPUv/OVFsAv+/bgiWb8LTYDdoNQtwAi899/02vXCP
	vZXVSWoleo2fgyzOV66pfMP0BpbcF5YzuWfAEg70JO0Ke2qZFQZT9+3IaEaddAxk
	XYfHtlOXQMHVfWdbpFCwEp9yiTbzb+LJ5AnR0n06rIhilFTgSurP5h5Rm0sQlnZt
	VoxPEg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkq4g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:01:07 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9211d51dd37so253397566d6.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205666; x=1796810466; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laZDowSIg7Uot8mV3L36S9+dlW+OUpw0iPCIf7Hfh2s=;
        b=gxc4WM5YGfOT+1zXmtSQwgqGFVuw0q74jfhbFaR4UyzDdwZSKiUar7cv2ZNxDfjqsn
         FqPAKkk110Zvc12Xwz6ed3uXangWrPn8mGxVhrxrbQe/3kdinaOaDY6GW4qXz+e1J7rS
         PgxajaUUg5gXyD1WhQloDpDhBpwW291itpi/LlbxeLQ6sWozhuipVdJ2ea4umlTj3BOe
         /UVkC3Lkf/Zgny7n4fLahjOIqc19/RtAxjJqmtb+Di5nfbhOk4rY6DbpYWjNoCBhpwKK
         HxzeDM88l6SQBfEpmJygf1ipmpjAGSs843htO1Pz1WSsKpb5kj6LWts7s6yfnVUM4XaS
         mNIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205666; x=1796810466;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laZDowSIg7Uot8mV3L36S9+dlW+OUpw0iPCIf7Hfh2s=;
        b=LTBxFNHYbQUuFYb2do2y0KdFNsmM4NR/ShQJNar7r0IufOejpqTPT3JnCARzT/jxxp
         DzRzjow6b7ieZbhEqx//K3tqDlfTM9uhAkAWEtuxq0HMrVhxphEQcO/5cidkriFV3a7u
         9c47g4dMx9dCDq1XGZmi981k6LbUmDnc99dah6XBwRUFoLhYmUgWKATZg75Et0mCLao8
         BZgv7VPrFN/1rAHhENq+J+BkuKUcrjWzBXJg/ABhVFb7HT9n9ewX6w08Tx+2/uGmVJFl
         7DnJSjlYgVpEMaeHVQzJbo68XcFRs6ywFoVIBNbv2mZGpdpzDIXWZYdJr6irupy8hg/g
         bTRw==
X-Forwarded-Encrypted: i=1; AL+hErFTV74ffL6fJ1seAyIVUS5yFmBqlEWmZ/W4xZ2cY2Hw9v3dYdItI/4CxMSdWnpBU14VHDm5TOT1kocn@vger.kernel.org
X-Gm-Message-State: APuU4Z9vbA5Xh+/Hls1Z7WPNbkCbwh2V2MiE7Oyj3b+mdXgUPvlCKpW1
	ydl5m+NIxHRXCdv9Xtkb9MM2dBsEqhcljPDoBIUKI3Tj/BGwedfgo3o7NnuhLVBN4GWqGfcSg6d
	zHfGuy4tSMp+c5x69teiurihgWOkKoYDh5ULUj/mGvebVzaT/O8ysGcJ6XRsFgasH
X-Gm-Gg: AZFdTZerLQfTRlsPEUvhkEO8f7qutcUa1w5sZ0/Z6pTVFWDJ790xFACYZufgdsW8AUS
	RbsU9AGgWcGzkJw9YlqZx+iYUWnvXeSDQ/ezZbBtqacAOx57i3lNV/SwxJLmNCYrjzWxQKEFx0Y
	wP/JsezBu4ASP1zohFUyGU/kqfWPFN1FHKNlsMg0W0B4kNWv3vYuwAlVhENRI/nU8F3lgGyeKzu
	Go3hfltnnKOSB0BLF2hB1GH5eTxTqfwcZniN7U4VkCVKf8yaSmuUWc5SKWOJQJ3iaXyFuNmoXVE
	WPnGBoJxq9SDm9CEF+RDd4H4fAeSdc8lPZRjtT/ArxkhruLBCS8S2M00D7NwJYtEYF9jHkUQeZU
	YkdMu1yJDyeswO9o/0OEiGITP0dJR5YVIXIu/ikSGmOmLnR4sMutAJbpO5ugCoG+xezBK0iBrCG
	vcIe4AA0Qv8M8BRP+4W6X3W5X3tp36KWtGjpqAtDN3zg==
X-Received: by 2002:ad4:5949:0:b0:921:b57:8aa9 with SMTP id 6a1803df08f44-921349df794mr792973286d6.4.1796205666083;
        Wed, 02 Dec 2026 02:01:06 -0800 (PST)
X-Received: by 2002:ad4:5949:0:b0:921:b57:8aa9 with SMTP id 6a1803df08f44-921349df794mr792972756d6.4.1796205665458;
        Wed, 02 Dec 2026 02:01:05 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:01:04 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:40 +0800
Subject: [PATCH v8 08/23] media: qcom: camss: csid: Scale the clocks with
 the CSI-2 link rate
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-8-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=10150;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=4aUrG0+JpI6BIukdQzLi1mLZfCgkujsMQSa10AI9cvw=;
 b=SoULkPQRt5QV/W+/Yx9JzAl8H0Rzy0kgWLCqbP8jyK1kzTYkynOc9V784b2jX5sogYFpKRM5I
 fSzJRoTi1UvDjEvSuhmLni+vAaOMDM/2A5rQEM752K+u1ckmqoj4FtX
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXwaylqpgg33/G
 OABdFO0LfaKAke0gNz2+1KYMNeJQtU3bL5kZ1Br6kPnkqtTb4I/RPVKgs4GeZ7xSBNlFBBxGGhm
 K3KvabBNN+Wp8GcU+LApr2a6IR0wgn5nlUVlvaVAU5ZjsRxUj8+DW8EDxBHDmOJZdPV4aICZc5T
 TAmE003LEEhtge+0jUtd+bN8VxRd9g2wXCrVjD0Px1omR77AKdAgZvU9PUgXkz442a9GSS0pTTU
 IrfJcB7Il7DKenrCdE54Hz1TgDwtOobLRqdnSEre2Jh6u/V5S6ZcB8orQvIjj8qy0PgJDaQ3ZMp
 18uz4dW0gDuzr0x0GF7F9s+XwG3jQdLuIF8AY3Gon1/MMjTfW/nnPxuldQCKxb4zk7r5SYhsRWu
 9c2USEDtspYfSrosrjSfwKRZErQFt8gEcksC+QhaXKZiN32Cde52uwWcNJ+SKVwqb+++U3lhPeo
 DKUQVUD8g/ZxHjzP5pQ==
X-Proofpoint-ORIG-GUID: 2ynJV2XI-2IVrs7Ab7pysq1fuUB87z9X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX/8BhnsxwGkrZ
 0NVbP9jWzpET9TUEwXY5q1ATRZTHGnVQvletScGRSNbYKxs6Kp1f9PTIFWpT/BcwTJXNF+AJGCV
 B5+SUxhGNQsTbeBmjK4bjtfI2f9nPrQ=
X-Proofpoint-GUID: 2ynJV2XI-2IVrs7Ab7pysq1fuUB87z9X
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fec63 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=1mbsq_4py20XrWrvqusA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

From: Loic Poulain <loic.poulain@oss.qualcomm.com>

Only the gen1 "csiN" clocks are scaled with the link rate of the sensor,
the CSID core and CSIPHY receive clocks of all the other SoCs are set to
the first rate of the resource table. A SoC can therefore only be
described for one sensor bandwidth: the lowest rate first breaks fast
sensors, the highest one burns power with the slow ones.

Compute the minimum rate from the link frequency for all generations.
The CSIPHY passes each D-PHY lane to the CSID over an 8 bit wide
interface clocked by the receive clock, so that clock has to run at the
per lane bit rate divided by 8, which is link_freq / 4. The core clock
must not be slower, hence the same minimum for it and the cap of the
receive clock at the core rate. The clocks are matched by suffix and
voted for with clk_set_rate_range(), as the CSIDs of the recent SoCs
share them.

Up to 1.8 Gbps/lane the selected rates are unchanged on every supported
SoC.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c | 212 ++++++++++++++++++++-----
 1 file changed, 170 insertions(+), 42 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index e8ecac3505b7789f84ecc233ebe62457b6690ff1..15bde95bea0788a307d2769a1ee780314a6b7b10 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -16,6 +16,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
+#include <linux/string.h>
 #include <media/media-entity.h>
 #include <media/mipi-csi2.h>
 #include <media/v4l2-device.h>
@@ -532,72 +533,197 @@ const struct csid_format_info *csid_get_fmt_entry(const struct csid_format_info
 	return &formats[0];
 }
 
+/* Match the core clock of the CSID */
+static bool csid_match_core_clock_name(struct camss_clock *clock)
+{
+	/* "csid", "vfe0_csid", "vfe_lite_csid", ... */
+	if (strends(clock->name, "csid"))
+		return true;
+
+	/* Named after the CSI port on the SoCs with a gen1 CSID */
+	return !strcmp(clock->name, "csi0") || !strcmp(clock->name, "csi1") ||
+	       !strcmp(clock->name, "csi2") || !strcmp(clock->name, "csi3");
+}
+
+/* Match the clock of the CSIPHY to CSID interface */
+static bool csid_match_phy_rx_clock_name(struct camss_clock *clock)
+{
+	/* "csiphy_rx", "csid_csiphy_rx", "vfe0_cphy_rx", ... */
+	return strends(clock->name, "phy_rx");
+}
+
+/* Match a clock whose rate depends on the CSI-2 link rate */
+static bool csid_match_scaled_clock_name(struct camss_clock *clock)
+{
+	return csid_match_core_clock_name(clock) ||
+	       csid_match_phy_rx_clock_name(clock);
+}
+
 /*
- * csid_set_clock_rates - Calculate and set clock rates on CSID module
- * @csiphy: CSID device
+ * csid_get_min_clock_rate - Get the rate the CSI-2 link requires
+ * @csid: CSID device
+ *
+ * The CSIPHY deserialises every D-PHY data lane into bytes and passes them to
+ * the CSID over an interface which is, as per the CSID HPG, 8 bits wide per
+ * lane and clocked by the CSIPHY receive clock. That clock has to run at the
+ * per lane bit rate divided by 8 at the very least. The link frequency is the
+ * DDR clock of the link, i.e. half the per lane bit rate, which makes the
+ * minimum rate link_freq / 4.
+ *
+ * Qualcomm recommends clocking the CSID core at least as fast as the CSIPHY
+ * receive clock feeding it, so the same minimum applies to the core clock.
+ *
+ * C-PHY maps 16 bits onto 7 symbols and needs a different ratio, but CAMSS
+ * does not support it so far.
+ *
+ * Return the minimum rate in Hz, clock margin included, or 0 if the link
+ * frequency of the sensor is not known
  */
-static int csid_set_clock_rates(struct csid_device *csid)
+static u64 csid_get_min_clock_rate(struct csid_device *csid)
 {
-	struct device *dev = csid->camss->dev;
 	const struct csid_format_info *fmt;
 	s64 link_freq;
-	int i, j;
-	int ret;
+	u64 min_rate;
 
 	fmt = csid_get_fmt_entry(csid->res->formats->formats, csid->res->formats->nformats,
-				 csid->fmt[MSM_CSIPHY_PAD_SINK].code);
+				 csid->fmt[MSM_CSID_PAD_SINK].code);
 	link_freq = camss_get_link_freq(&csid->subdev.entity, fmt->bpp,
 					csid->phy.lane_cnt);
 	if (link_freq < 0)
-		link_freq = 0;
+		return 0;
+
+	min_rate = link_freq / 4;
+	camss_add_clock_margin(&min_rate);
+
+	return min_rate;
+}
+
+/* Get the lowest level of a clock above min_rate, or -EINVAL if there is none */
+static int csid_find_clock_level(struct camss_clock *clock, u64 min_rate)
+{
+	int i;
+
+	/* Play safe with the highest level if the link rate is not known */
+	if (!min_rate)
+		return clock->nfreqs - 1;
+
+	for (i = 0; i < clock->nfreqs; i++)
+		if (clock->freq[i] > min_rate)
+			return i;
+
+	return -EINVAL;
+}
+
+/* Lower a level down to max_rate, but never below what min_rate needs */
+static int csid_cap_clock_level(struct camss_clock *clock, int level,
+				u64 min_rate, u64 max_rate)
+{
+	while (level > 0 && clock->freq[level] > max_rate &&
+	       clock->freq[level - 1] > min_rate)
+		level--;
+
+	return level;
+}
+
+/*
+ * csid_set_clock_rates - Calculate and set clock rates on CSID module
+ * @csid: CSID device
+ */
+static int csid_set_clock_rates(struct csid_device *csid)
+{
+	struct device *dev = csid->camss->dev;
+	u64 min_rate = csid_get_min_clock_rate(csid);
+	u64 core_rate = 0;
+	int i, j;
+	int ret;
+
+	/*
+	 * Settle the rate of the core clock first, as the receive clock must
+	 * not outrun it and the clocks are not listed in a fixed order.
+	 */
 
 	for (i = 0; i < csid->nclocks; i++) {
 		struct camss_clock *clock = &csid->clock[i];
 
-		if (!strcmp(clock->name, "csi0") ||
-		    !strcmp(clock->name, "csi1") ||
-		    !strcmp(clock->name, "csi2") ||
-		    !strcmp(clock->name, "csi3")) {
-			u64 min_rate = link_freq / 4;
-			long rate;
+		if (!clock->nfreqs || !csid_match_core_clock_name(clock))
+			continue;
 
-			camss_add_clock_margin(&min_rate);
+		j = csid_find_clock_level(clock, min_rate);
+		if (j < 0) {
+			dev_err(dev, "Link rate is too high for the %s clock\n",
+				clock->name);
+			return j;
+		}
 
-			for (j = 0; j < clock->nfreqs; j++)
-				if (min_rate < clock->freq[j])
-					break;
+		core_rate = max_t(u64, core_rate, clock->freq[j]);
+	}
 
-			if (j == clock->nfreqs) {
-				dev_err(dev,
-					"Pixel clock is too high for CSID\n");
-				return -EINVAL;
-			}
+	for (i = 0; i < csid->nclocks; i++) {
+		struct camss_clock *clock = &csid->clock[i];
 
-			/* if sensor pixel clock is not available */
-			/* set highest possible CSID clock rate */
-			if (min_rate == 0)
-				j = clock->nfreqs - 1;
+		if (!clock->nfreqs)
+			continue;
 
-			rate = clk_round_rate(clock->clk, clock->freq[j]);
-			if (rate < 0) {
-				dev_err(dev, "clk round rate failed: %ld\n",
-					rate);
-				return -EINVAL;
-			}
+		if (!csid_match_scaled_clock_name(clock)) {
+			/* The remaining clocks run at their lowest level */
 
-			ret = clk_set_rate(clock->clk, rate);
-			if (ret < 0) {
-				dev_err(dev, "clk set rate failed: %d\n", ret);
-				return ret;
-			}
-		} else if (clock->nfreqs) {
 			clk_set_rate(clock->clk, clock->freq[0]);
+			continue;
+		}
+
+		j = csid_find_clock_level(clock, min_rate);
+		if (j < 0) {
+			dev_err(dev, "Link rate is too high for the %s clock\n",
+				clock->name);
+			return j;
+		}
+
+		/*
+		 * There is nothing to gain from running the receive clock
+		 * faster than the core clock, as long as the link rate is
+		 * still covered.
+		 */
+		if (core_rate && csid_match_phy_rx_clock_name(clock))
+			j = csid_cap_clock_level(clock, j, min_rate, core_rate);
+
+		/*
+		 * Vote for the rate as a minimum, as the clock may be shared
+		 * with another CSID which needs it to run faster.
+		 */
+		ret = clk_set_rate_range(clock->clk, clock->freq[j], ULONG_MAX);
+		if (ret < 0) {
+			dev_err(dev, "clk set rate range failed: %d\n", ret);
+			return ret;
 		}
 	}
 
 	return 0;
 }
 
+/*
+ * Drop the minimum rates the CSID votes for and take its clocks back to their
+ * lowest level, or to the lowest level the other users of a shared clock need.
+ */
+static void csid_release_clock_rates(struct csid_device *csid)
+{
+	int i;
+
+	for (i = 0; i < csid->nclocks; i++) {
+		struct camss_clock *clock = &csid->clock[i];
+		long rate;
+
+		if (!clock->nfreqs || !csid_match_scaled_clock_name(clock))
+			continue;
+
+		clk_drop_range(clock->clk);
+
+		/* Round first, so that the rate respects the other votes */
+		rate = clk_round_rate(clock->clk, clock->freq[0]);
+		if (rate > 0)
+			clk_set_rate(clock->clk, rate);
+	}
+}
+
 /*
  * csid_hw_version - CSID hardware version query
  * @csid: CSID device
@@ -705,11 +831,11 @@ static int csid_set_power(struct v4l2_subdev *sd, int on)
 
 		ret = csid_set_clock_rates(csid);
 		if (ret < 0)
-			goto err_regulators_disable;
+			goto err_release_clock_rates;
 
 		ret = camss_enable_clocks(csid->nclocks, csid->clock, dev);
 		if (ret < 0)
-			goto err_regulators_disable;
+			goto err_release_clock_rates;
 
 		csid->phy.need_vc_update = true;
 
@@ -723,6 +849,7 @@ static int csid_set_power(struct v4l2_subdev *sd, int on)
 	} else {
 		disable_irq(csid->irq);
 		camss_disable_clocks(csid->nclocks, csid->clock);
+		csid_release_clock_rates(csid);
 		regulator_bulk_disable(csid->num_supplies,
 				       csid->supplies);
 		pm_runtime_put_sync(dev);
@@ -734,7 +861,8 @@ static int csid_set_power(struct v4l2_subdev *sd, int on)
 err_reset:
 	disable_irq(csid->irq);
 	camss_disable_clocks(csid->nclocks, csid->clock);
-err_regulators_disable:
+err_release_clock_rates:
+	csid_release_clock_rates(csid);
 	regulator_bulk_disable(csid->num_supplies, csid->supplies);
 err_pm_put:
 	pm_runtime_put_sync(dev);

-- 
2.34.1

