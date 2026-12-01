Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104850;
	b=g03yCuNk+pag2xM/N40hqqed6ZithNYvzELMQSNJTrE8ZQ1xtt88El9ki9eSJu0sgwwg
	 6sTOqVV2P7yf/VIaPWX/nm6APEvbWdCRkm5xgdKkP7LSw28HD6Zb+Ds2MEv3u4x5KIkIN
	 B/T6p2ef47sKMZiREk8/w2I5E97MSdYcJ2k7j7FZwaSjGg2dWiyud7UZ645jNEsSvxUQM
	 ljzABs+CvpagQ3wOVQanaDKF/SqctVNvb8VY0BcGd4bEZP4+Y9caeNA4OiDpCf2HkmAAr
	 WeeYfVgOwS4mYswjNKxSo6GmpFzVMrzEfCDmv1rgLrk+MSuhGtbF4p/25D++9SaovFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n4AiteLwGCR5nlC93bFpKp7uBErdVQPkPspBV3F8dh0=;
	b=LiqehyltEl3pJCow9vFWVojmfz+Xm4Og/RTiYJSqJCfe98N0BNM803DM85cgVmi0ibRe
	 GsF3g8C5ZFuVNU1yVd8ofcRNcGdeN01TdayOaql0Gw4avCNooVuJmulIeJ5jVaHe4KnhR
	 PWwHfrMOB3niHVVxWQkyXWcAJltj7cmk2fyGXSPSRHyJVxUQJEXVMHvLwfgV1Q9yWEcrH
	 9EL69UOZ6bN6UtUdWAeaLmshBLOGQOd1M9+eboY6umSm54dZHnW3JVN4kzFjlE5GrQN+4
	 PJtER2zFCePIpFHpoh65a09Us8o3T9xQovbpQMGvIfouHD//q9y7uTuYcH7xFYmdu8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QSZiajZ4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="M2RKY/u0";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B56D606A327
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 06:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B56D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QSZiajZ4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M2RKY/u0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KvUJ2784494
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 06:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n4AiteLwGCR5nlC93bFpKp7uBErdVQPkPspBV3F8dh0=; b=QSZiajZ4JjUJCOqz
	vlPIpUBuGrLBbgVonxDpr3U0zt5bcXPLEteovXAIaaViNQ/73vuraqYMpnOlJwfq
	/vW3NZaXPKmP8W7OF6wtS3gelMRjPupocM5QJ5QjsM96ZPZT666+D1tO5Hi4skSR
	JxwQVIzDaG3I396Uos93VbGRwbYwngW10R9qs4dMnVuopsUFVbKq72NX1h+4AhbX
	vudlA7s23FQWpVOgZejYrMYDrDl2lwgPH1wSrnjlIhhdZkfpgJQzs6Rx5nHmkw+1
	Hg+YKczPnKSpWTc8NdsuTUcJ3e7KYv9GAWIiQZVLh2m95UgRzDPLlL8WaMEaR1Y+
	oWKwFA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx246w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:00:48 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b647bbf8a9so10134608b3a.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796104848; x=1796709648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n4AiteLwGCR5nlC93bFpKp7uBErdVQPkPspBV3F8dh0=;
        b=M2RKY/u0HprK7VUWC2bri0zqO5OmABf0rGC3Dd6YvyTohYFAhH3SbLb+/iFsRUfYiV
         4EUbmDSgkqDVbuKPD7TAHd5wvz7XQ7BhiJjDhHO8iFbD/eNY6tmXysdOzUAxtMxDRyjo
         CL86MBv8BgxjC/SflOkNQgtEOxQzWqeqYC1wvZ5uSGhkQugMdXoaJnJR+4Bor2LLN9Hh
         1PmCriI5Qb/2mDlx8L434xRL/lH9KKzs3nm5c95Zn8FKl4ScLQrsE35xIeul/R/6Lcwb
         K2k2XQ6mjirzZWE41TWruDO9uLo+KssPE71uD3DVJpVCrauOAOcdI2aKAW85Fd3pGjsp
         bbIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104848; x=1796709648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n4AiteLwGCR5nlC93bFpKp7uBErdVQPkPspBV3F8dh0=;
        b=j0ptbYsNjH6mY/wVn+snHOxktsfMdBT7OM1Bk1USJnCPMbTA5soiBhaCi+JxyWsPVW
         jgGprarJUeQEIP3jiNciXeJRMyDSYR+KdqIGda9mXXC1/wYq0YaKHPh+dblotVmtKiLL
         iU2IBpJk/tZqENQdRIOH/brWGlOsjjPzRErKSpUZciUZcC/jXF3flB3i2pnz7Zh9MX+c
         8MA2aQ8xcS205eSoHXSLpddoq7OXOyj/UvnyAWRxAG/Tx0L/teL7WQqT6SC2NdS0mHUv
         gkafkG9bT9ID2zVA0wW7xOhCwJczyS/DzC7EmR6JLl5rs+ffomW/nfQuVQJ8hUyoVciG
         ETug==
X-Forwarded-Encrypted: i=1; AL+hErEW2c8PwuEbzBSM77HWh/CmWighjIFpQiaYVeoNWlOLReBgWpYyWcDHHYTy1Ij4dmYrL83TNrL+kqLp@vger.kernel.org
X-Gm-Message-State: APuU4Z+V9EIOUZOYmTwgyrE3IpEge6HfI5vJ8iXgktjM63tkVfnRs7pX
	qNFBIBeIH4ONak2074VeqhA8XfHKfkk1bhbPzw9ndRp0BqQUGIOMjsfz6V17c1dRNOgkjN57vBE
	Sqy9iDSU0lUApgyxRDuUEtiNY4FwHUzVJyRZinaW7awiCKeA8fzJUmoJycHDpWhQ=
X-Gm-Gg: AZFdTZe6v362cZsgGBf7elQV10I+sxi1OsAs1FH1pIaDpNbneSFv35A2rcsMiYrmw69
	heKPgA9ikeNEDoA2SyRFAQy2ESzY58AkLci8wCvd8WuFbh7GuODnxOFvnkUOIOun9bw4UBuU+zn
	RYLs8FKFbYKWvQAQT2cHBrqRWoRL7DJ5ghzf/ZGnUReEeGwqZY/1IjeUuaMuYo/+P8WSI7IWRxH
	ibnvBbgOU72W+O07gtjp/T2ZCyIzHwbEiwjtG5qpV3qCjM7t36kzLdiz6bLXMMsxANAcrVTTrX0
	/vhQcX6NXP+F63nb9KZN5YixY49r/BAXwlgHHz16jF5rUSDV1J7WW9XPO2ewCtWbQeS72WDrSYU
	L3BtQbd43s/MRJr8xfRN6z4LiPstW9G9J8uTzkogWCFbE7HVpECppKRaGRiPZzuHbi2IlRXZT43
	powsQ=
X-Received: by 2002:a05:6a00:1382:b0:882:7bed:3b3b with SMTP id d2e1a72fcca58-8c87c481e1cmr34583021b3a.36.1796104848027;
        Mon, 30 Nov 2026 22:00:48 -0800 (PST)
X-Received: by 2002:a05:6a00:1382:b0:882:7bed:3b3b with SMTP id d2e1a72fcca58-8c87c481e1cmr34582976b3a.36.1796104847375;
        Mon, 30 Nov 2026 22:00:47 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d329855224sm7332305b3a.38.2026.11.30.22.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:00:47 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:30:13 +0530
Subject: [PATCH v2 2/3] power: supply: qcom_battmgr: Gate power supplies on
 battmgr-interfaces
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
Message-Id: <20261201-add_dc_in_support-v2-2-ce0714828365@oss.qualcomm.com>
References: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
In-Reply-To: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org, raj.aryan@oss.qualcomm.com,
        kamal.wadhwa@oss.qualcomm.com, jishnu.prakash@oss.qualcomm.com,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796104833; l=10738;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=E9a1+kctK5UkRIBVja83cgO0721NDHpShLxtDVdfrJU=;
 b=ZriV3CKWuo5xcsqYJ4kkqr4fYhrR0ENcWnH7NHuXcnn4kGIn6Y4HjHZdSuKuRGp7rCERe0m96
 GGxdgoreCt/CJvPwwMiPIxJpm7nQM6kFfwGUC5NUKaTL1vkZ+zx16Ng
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0e6290 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=GCOMfB8nGCZFh7o9Ew4A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: yz8DJQWvPsyt_wV93ypNnVKRZlygZr6J
X-Proofpoint-GUID: yz8DJQWvPsyt_wV93ypNnVKRZlygZr6J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfXyd5ws/rLHZWQ
 KK5xmn8VA1pY9GVKjVbT0b4g4SSV2vPsjvBRmZNvBhGI2mVQITdTfFh7uWm9YebwyNwRV3jodmB
 AC7n4QO4HVlWJFk94KvYP2P7eFE8R/8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX+VsJ4TBLkGPs
 qECL95JCbTpJSP0U6dWRPpT5t05fDA6oHvsiPKmXqAwr1m51irXz0R5zS4HUS1PIzkeyfuPJegG
 Eb5bKLzP2FsbWSXVW1iGACAzkVYbSQcziyEUUwxzdDd4xxzgqJaWYxtWcotPCAwwAmq0B79CU6m
 hgIpJQEmNvqNN9bz89yJeYLZAoSih6ROODalSMEtKOdZlSfqS2neNfnpqmd0Txwzh/jmc2Xq3eU
 +N6x16wsYSQiqamIHOxEiFolQKV+878/UE9qDZei2swcQt671j7/YOCc/v/Reox2fVqez1nMWa2
 TmhakvpeBLAfh6+qkWZFxEuBhXpXkzr1yD3dsizTi3jc418VkcAmqtrpbBhWR9oC7fTJ6mL9B4W
 t4LbVq4+2SbK2mmO2OXiGo/q5c7G1HL9iVyyBnFNJPucTcYEvFJexeHMDSqhJv7CyRGQiuBvdF+
 rnIrUL/QB8EIx7p0O2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010023

Add support for the "qcom,battmgr-interfaces" device tree property.
When present, only the listed power-supply interfaces (ac, battery,
usb, wireless) are registered by the driver, instead of unconditionally
registering all four regardless of what hardware a given board
actually has. When the property is absent, all four interfaces are
registered, matching existing behaviour.

The AC-only, batteryless DC-adapter case (previously handled by the
"qcom,batteryless" boolean and its dedicated MAINS-typed battery slot)
is now expressed by listing "ac" without "battery": the SM8350/SM8550
branch registers the same MAINS-typed descriptor as the AC power
supply instead of the battery slot.

Since interfaces that aren't requested are no longer registered,
qcom_battmgr_notification() is updated to guard each power_supply_changed()
call against a NULL power supply pointer.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 drivers/power/supply/qcom_battmgr.c | 201 +++++++++++++++++++++++++++---------
 1 file changed, 155 insertions(+), 46 deletions(-)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 69473ea753f6..5ae49abfbe0f 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -14,6 +14,7 @@
 #include <linux/soc/qcom/pdr.h>
 #include <linux/soc/qcom/pmic_glink.h>
 #include <linux/math.h>
+#include <linux/string.h>
 #include <linux/units.h>
 
 #define BATTMGR_CHEMISTRY_LEN	4
@@ -27,6 +28,13 @@ enum qcom_battmgr_variant {
 	QCOM_BATTMGR_X1E80100,
 };
 
+#define QCOM_BATTMGR_IFACE_AC		BIT(0)
+#define QCOM_BATTMGR_IFACE_BATTERY	BIT(1)
+#define QCOM_BATTMGR_IFACE_USB		BIT(2)
+#define QCOM_BATTMGR_IFACE_WIRELESS	BIT(3)
+#define QCOM_BATTMGR_IFACE_ALL		(QCOM_BATTMGR_IFACE_AC | QCOM_BATTMGR_IFACE_BATTERY | \
+					 QCOM_BATTMGR_IFACE_USB | QCOM_BATTMGR_IFACE_WIRELESS)
+
 #define BATTMGR_BAT_STATUS		0x1
 
 #define BATTMGR_REQUEST_NOTIFICATION	0x4
@@ -335,6 +343,7 @@ struct qcom_battmgr {
 	struct qcom_battmgr_wireless wireless;
 
 	struct work_struct enable_work;
+	unsigned long interfaces;
 
 	/*
 	 * @lock is used to prevent concurrent power supply requests to the
@@ -1015,6 +1024,47 @@ static const struct power_supply_desc sm8550_bat_psy_desc = {
 	.property_is_writeable = qcom_battmgr_bat_is_writeable,
 };
 
+static int qcom_battmgr_dcin_get_property(struct power_supply *psy,
+					  enum power_supply_property psp,
+					  union power_supply_propval *val)
+{
+	struct qcom_battmgr *battmgr = power_supply_get_drvdata(psy);
+	int ret;
+
+	if (!battmgr->service_up)
+		return -EAGAIN;
+
+	ret = qcom_battmgr_bat_sm8350_update(battmgr, psp);
+	if (ret < 0)
+		return ret;
+
+	switch (psp) {
+	case POWER_SUPPLY_PROP_STATUS:
+		val->intval = battmgr->status.status;
+		break;
+	case POWER_SUPPLY_PROP_PRESENT:
+		val->intval = battmgr->info.present;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static const enum power_supply_property dcin_props[] = {
+	POWER_SUPPLY_PROP_STATUS,
+	POWER_SUPPLY_PROP_PRESENT,
+};
+
+static const struct power_supply_desc dcin_psy_desc = {
+	.name = "qcom-battmgr-dcin",
+	.type = POWER_SUPPLY_TYPE_MAINS,
+	.properties = dcin_props,
+	.num_properties = ARRAY_SIZE(dcin_props),
+	.get_property = qcom_battmgr_dcin_get_property,
+};
+
 static int qcom_battmgr_ac_get_property(struct power_supply *psy,
 					enum power_supply_property psp,
 					union power_supply_propval *val)
@@ -1327,13 +1377,16 @@ static void qcom_battmgr_notification(struct qcom_battmgr *battmgr,
 	case NOTIF_BAT_STATUS:
 	case NOTIF_BAT_PROPERTY:
 	case NOTIF_BAT_CHARGING_STATE:
-		power_supply_changed(battmgr->bat_psy);
+		if (battmgr->bat_psy)
+			power_supply_changed(battmgr->bat_psy);
 		break;
 	case NOTIF_USB_PROPERTY:
-		power_supply_changed(battmgr->usb_psy);
+		if (battmgr->usb_psy)
+			power_supply_changed(battmgr->usb_psy);
 		break;
 	case NOTIF_WLS_PROPERTY:
-		power_supply_changed(battmgr->wls_psy);
+		if (battmgr->wls_psy)
+			power_supply_changed(battmgr->wls_psy);
 		break;
 	default:
 		dev_err(battmgr->dev, "unknown notification: %#x\n", notification);
@@ -1790,6 +1843,36 @@ static const struct of_device_id qcom_battmgr_of_variants[] = {
 
 static char *qcom_battmgr_battery[] = { "battery" };
 
+static const char * const qcom_battmgr_iface_names[] = {
+	[0] = "ac",
+	[1] = "battery",
+	[2] = "usb",
+	[3] = "wireless",
+};
+
+static unsigned long qcom_battmgr_parse_interfaces(struct device *dev)
+{
+	const char *iface[ARRAY_SIZE(qcom_battmgr_iface_names)];
+	unsigned long mask = 0;
+	int count, i, j;
+
+	count = device_property_read_string_array(dev, "qcom,battmgr-interfaces",
+						  iface, ARRAY_SIZE(iface));
+	if (count < 0)
+		return QCOM_BATTMGR_IFACE_ALL;
+
+	for (i = 0; i < count; i++) {
+		for (j = 0; j < ARRAY_SIZE(qcom_battmgr_iface_names); j++) {
+			if (!strcmp(iface[i], qcom_battmgr_iface_names[j])) {
+				mask |= BIT(j);
+				break;
+			}
+		}
+	}
+
+	return mask;
+}
+
 static int qcom_battmgr_probe(struct auxiliary_device *adev,
 			      const struct auxiliary_device_id *id)
 {
@@ -1819,6 +1902,7 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 	mutex_init(&battmgr->lock);
 	init_completion(&battmgr->ack);
 
+	battmgr->interfaces = qcom_battmgr_parse_interfaces(dev);
 	match = of_match_device(qcom_battmgr_of_variants, dev->parent);
 	if (match)
 		battmgr->variant = (unsigned long)match->data;
@@ -1832,50 +1916,75 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 
 	if (battmgr->variant == QCOM_BATTMGR_SC8280XP ||
 	    battmgr->variant == QCOM_BATTMGR_X1E80100) {
-		if (battmgr->variant == QCOM_BATTMGR_X1E80100)
-			psy_desc = &x1e80100_bat_psy_desc;
-		else
-			psy_desc = &sc8280xp_bat_psy_desc;
-
-		battmgr->bat_psy = devm_power_supply_register(dev, psy_desc, &psy_cfg);
-		if (IS_ERR(battmgr->bat_psy))
-			return dev_err_probe(dev, PTR_ERR(battmgr->bat_psy),
-					     "failed to register battery power supply\n");
-
-		battmgr->ac_psy = devm_power_supply_register(dev, &sc8280xp_ac_psy_desc, &psy_cfg_supply);
-		if (IS_ERR(battmgr->ac_psy))
-			return dev_err_probe(dev, PTR_ERR(battmgr->ac_psy),
-					     "failed to register AC power supply\n");
-
-		battmgr->usb_psy = devm_power_supply_register(dev, &sc8280xp_usb_psy_desc, &psy_cfg_supply);
-		if (IS_ERR(battmgr->usb_psy))
-			return dev_err_probe(dev, PTR_ERR(battmgr->usb_psy),
-					     "failed to register USB power supply\n");
-
-		battmgr->wls_psy = devm_power_supply_register(dev, &sc8280xp_wls_psy_desc, &psy_cfg_supply);
-		if (IS_ERR(battmgr->wls_psy))
-			return dev_err_probe(dev, PTR_ERR(battmgr->wls_psy),
-					     "failed to register wireless charing power supply\n");
+		if (battmgr->interfaces & QCOM_BATTMGR_IFACE_BATTERY) {
+			if (battmgr->variant == QCOM_BATTMGR_X1E80100)
+				psy_desc = &x1e80100_bat_psy_desc;
+			else
+				psy_desc = &sc8280xp_bat_psy_desc;
+
+			battmgr->bat_psy = devm_power_supply_register(dev, psy_desc, &psy_cfg);
+			if (IS_ERR(battmgr->bat_psy))
+				return dev_err_probe(dev, PTR_ERR(battmgr->bat_psy),
+						     "failed to register battery power supply\n");
+		}
+
+		if (battmgr->interfaces & QCOM_BATTMGR_IFACE_AC) {
+			battmgr->ac_psy = devm_power_supply_register(dev, &sc8280xp_ac_psy_desc,
+								     &psy_cfg_supply);
+			if (IS_ERR(battmgr->ac_psy))
+				return dev_err_probe(dev, PTR_ERR(battmgr->ac_psy),
+						     "failed to register AC power supply\n");
+		}
+
+		if (battmgr->interfaces & QCOM_BATTMGR_IFACE_USB) {
+			battmgr->usb_psy = devm_power_supply_register(dev, &sc8280xp_usb_psy_desc,
+								      &psy_cfg_supply);
+			if (IS_ERR(battmgr->usb_psy))
+				return dev_err_probe(dev, PTR_ERR(battmgr->usb_psy),
+						     "failed to register USB power supply\n");
+		}
+
+		if (battmgr->interfaces & QCOM_BATTMGR_IFACE_WIRELESS) {
+			battmgr->wls_psy = devm_power_supply_register(dev, &sc8280xp_wls_psy_desc,
+								      &psy_cfg_supply);
+			if (IS_ERR(battmgr->wls_psy))
+				return dev_err_probe(dev, PTR_ERR(battmgr->wls_psy),
+						     "failed to register wireless charing power supply\n");
+		}
 	} else {
-		if (battmgr->variant == QCOM_BATTMGR_SM8550)
-			psy_desc = &sm8550_bat_psy_desc;
-		else
-			psy_desc = &sm8350_bat_psy_desc;
-
-		battmgr->bat_psy = devm_power_supply_register(dev, psy_desc, &psy_cfg);
-		if (IS_ERR(battmgr->bat_psy))
-			return dev_err_probe(dev, PTR_ERR(battmgr->bat_psy),
-					     "failed to register battery power supply\n");
-
-		battmgr->usb_psy = devm_power_supply_register(dev, &sm8350_usb_psy_desc, &psy_cfg_supply);
-		if (IS_ERR(battmgr->usb_psy))
-			return dev_err_probe(dev, PTR_ERR(battmgr->usb_psy),
-					     "failed to register USB power supply\n");
-
-		battmgr->wls_psy = devm_power_supply_register(dev, &sm8350_wls_psy_desc, &psy_cfg_supply);
-		if (IS_ERR(battmgr->wls_psy))
-			return dev_err_probe(dev, PTR_ERR(battmgr->wls_psy),
-					     "failed to register wireless charing power supply\n");
+		if (battmgr->interfaces & QCOM_BATTMGR_IFACE_BATTERY) {
+			if (battmgr->variant == QCOM_BATTMGR_SM8550)
+				psy_desc = &sm8550_bat_psy_desc;
+			else
+				psy_desc = &sm8350_bat_psy_desc;
+
+			battmgr->bat_psy = devm_power_supply_register(dev, psy_desc, &psy_cfg);
+			if (IS_ERR(battmgr->bat_psy))
+				return dev_err_probe(dev, PTR_ERR(battmgr->bat_psy),
+						     "failed to register battery power supply\n");
+		} else if (battmgr->interfaces & QCOM_BATTMGR_IFACE_AC) {
+			battmgr->bat_psy = devm_power_supply_register(dev, &dcin_psy_desc,
+								      &psy_cfg);
+			if (IS_ERR(battmgr->bat_psy))
+				return dev_err_probe(dev, PTR_ERR(battmgr->bat_psy),
+						     "failed to register AC power supply\n");
+		}
+
+		if (battmgr->interfaces & QCOM_BATTMGR_IFACE_USB) {
+			battmgr->usb_psy = devm_power_supply_register(dev, &sm8350_usb_psy_desc,
+								      &psy_cfg_supply);
+			if (IS_ERR(battmgr->usb_psy))
+				return dev_err_probe(dev, PTR_ERR(battmgr->usb_psy),
+						     "failed to register USB power supply\n");
+		}
+
+		if (battmgr->interfaces & QCOM_BATTMGR_IFACE_WIRELESS) {
+			battmgr->wls_psy = devm_power_supply_register(dev, &sm8350_wls_psy_desc,
+								      &psy_cfg_supply);
+			if (IS_ERR(battmgr->wls_psy))
+				return dev_err_probe(dev, PTR_ERR(battmgr->wls_psy),
+						     "failed to register wireless charing power supply\n");
+		}
 	}
 
 	battmgr->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_BATTMGR,

-- 
2.34.1

