Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528652;
	b=Wv9sQWjb2MeC82LLWqnMa+mH0tRmlGgCqEi3mS4Ec0lRusIvykYMh0sh04PcjTJXNTVn
	 bm6Xwlm29P1pX1RmRhBc7OfFwa/dJZ3pmvNtnHFp7oFA+om8596XcVboapkJycSL7pYWJ
	 Fqcx2XO0ss2iYuDk068xDvLnx5KABgFwJVILJH8mQ3l9PkS1u2OMdW1cXWorL2BYTtrdk
	 J1ZrtMMU8CjffVODgR9lcC016kDPGSDKxuJZOgg0UTA+V4ig45BrdF3QxFR2mAm1L/xav
	 hpgACH79acQAY5K+k4E4i7soD7ZPHkOiWdrm0SsNm3yGwZtel0e5yeA3VHlc6pnRXAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528652;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UHf31dDNOi8JLABB5L+6bDFCKqWoF6LYJFc9g/j//3g=;
	b=JR7NwYNxc3TCjJ4ioHcGA/JrUzz4PkVS1LBVHWQWXFtEV9wAqYyp1KCQ0LpKiPqgr91F
	 JZwBkUzC9QqEWzS4qgTzlPvISAABjv3OEoO3SSfcQezXj4XMzEumlifuwjqErv8qKbPPu
	 mXDmJaFZtmB5JqnbX6LLEXj6380MXHfPykMWrzLPC+stlohZbXt040EbtnTxuQnO/lv0N
	 N1Ny5PkRtE0919jk18kZLbFGrm8IctucmP0iAqYMutuTk3Z3UG11h/kg+UlkaBRvB36U3
	 k+iI14Kz811uBsFcDVjTdmfNY64zDHbsRIqBGM1AjXf7OFm7+U88nqId4RJfHhdfUJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlE5I7cG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="JElRP/0f";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE71606A696
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FE71606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlE5I7cG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JElRP/0f
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8ZZe4068358
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:30:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UHf31dDNOi8JLABB5L+6bDFCKqWoF6LYJFc9g/j//3g=; b=hlE5I7cG/bHJGD3l
	YwWoljg18oN9ryntFE4SYpWjPlB+WFA2JAGdNsRc2i92s+a1kSSB+Y2LHsob9/Kq
	V68uO6uii9KsT9IvF9kkRSymRI8s6iPTHBJR2n73AmY9gJ5jfUM5YG6rHBr6G31U
	w7ZjtkzbpWYevZvNMTvO6QUOzEjWinlWQhTE5e3iXpLZZ/T9KyQOpf+sEW11hnJK
	HxLjtGNZAnkIHZPKsz9RWn9Ssew8S00FFs5IMNLrakPkpsgO4HsKKuzV4HrFORQD
	fLvK+aI+P665VADkyXlsXxN8YVkMi2Pa4jSOwzi2TzeMVSnpckbGFIEYmkPbQRcA
	SQBwiA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yjfqn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:30:49 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495dd0f07eso213285685a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528648; x=1798133448; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UHf31dDNOi8JLABB5L+6bDFCKqWoF6LYJFc9g/j//3g=;
        b=JElRP/0f8qy5dOjGT8foIseEVvtZcxWimE+lIpx6FSWOqqQoxufEJozvKtzVfsBcTZ
         wdKt3oZ1GT7Utmmw7C1RkvtUC0y4tDIGIiXfYn6wdj6aEU+KDry8ssnMip5PCaxPbel8
         5btEr71z7Y0yJGwq2LAg+A/04suIlqfxlU3Okiw5fz3+cN30356lGkxpb9UqOLPYaBkd
         Vzarxg6CyG9sDniIaZFtT9eo/PSA2DUU1uV21MQPAwsLmTOFBhdKZ7YhK9Hj7XlACl7a
         nyeU70xLUJE9/PEjwW3B8DCUXATvMIgrifA9Cxv1vw3s9mHUmeInjVx26EFvQ7D1dGvd
         MpFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528648; x=1798133448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UHf31dDNOi8JLABB5L+6bDFCKqWoF6LYJFc9g/j//3g=;
        b=bRysgWMq7p6BY1D9hCeBsJ6yRdt726fofthSqDyINx8qgkhY8VYgxZJks85p2h+Z6P
         urb9SxGYDk8T6LxFY7KOajhZExSVoDUKbBEZzk4/MiYz1EBtL+c1bWEhaUvH1WN7K13h
         5NRRUwGFjM9UrbIjPG+7pUg42F3BMHjZC4eIGilo2eN+7E6aZ1jG4T3B0jEHc1qajiok
         BvjkwJzNWwvnxIxZs2Ww6bLFGitBi0GHU1cGntsi2tVLsgOH3hVI5WMPiK1kvbLIU6JI
         lTycjf6e4cR40cyT9mqVS6aoRN/qg43E9bSvjRQ98SPgcglTfPB8gxBtvKrNBVwE+zpY
         sdtA==
X-Forwarded-Encrypted: i=1; AL+hErHHzbyRXFQrSsr8SxpgSePzaaZuToIX7qj99MO81mItIdZ154aBM7fIce+s6qxZNC2Hpix/gudBAdLU@vger.kernel.org
X-Gm-Message-State: AB4q+uGKc6qo6/DChdVIXJtf8lRf7U0Uox6RSCFmBVDhD6Z4sbPK4IsX
	Dq2RgFbC1iCSto5FfLGAtxFDwu7Luo2BZBwu1zqEWVnGy0zG7ROfG0dkBcN7BvrJPK4Vzz22xEi
	dT1sAk9i1VrwfgeM9IZHJZ1rbVqt8VKiVMGUKo+01/a5kMD8DxKzR5E3r2orkXlLP
X-Gm-Gg: AZFdTZd4YZcGjxuFAy104wVk6nc+xGXh/SOofjlRLxr1xVZkp+H4ODgT3ROAvW5oEDB
	f0RKbqZildcI2fsUDuw4jmRJRx2thOEi/fPCTIzSsRg8jWYP3x1wNhUfFhK4Wz1nmUN3Xva0JaF
	3NzT6RWgczVaWVJKq0TwSOJhQvGxYfk9YnsNBKWTFZGG8sTARYSu9jI/q7OeIpzM3PwHj+hIqb8
	TmUBgVgQXTLlUBAOPNt2cHrbg3jLjxX3EeG8HObeAmrTbtptjFHPHFH9kdH/vrsR+VGiUweqhQi
	A6P4o3cdyb2EdoAYtCCUM/1wTnYP33TD+fqZ0gG3gpz+vLBbBfc3kC5yBU3qNRbdRggzUV/lFcv
	HAWcSvXNhyZJwbEeDTdXZTotALlFRxf5xG9ByXq38wqlmVRUv3skG9xJ5VINoxhVV0EYPxCIryS
	7t6P/CP0KPqte8AUnUfD7bafdyaKttb/biKr1/ouxBkQ4OG+U71RCJu6hDuQ==
X-Received: by 2002:a05:620a:4005:b0:93e:c12c:fbc6 with SMTP id af79cd13be357-94f14208d75mr432368385a.83.1797528648134;
        Thu, 17 Dec 2026 09:30:48 -0800 (PST)
X-Received: by 2002:a05:620a:4005:b0:93e:c12c:fbc6 with SMTP id af79cd13be357-94f14208d75mr432359885a.83.1797528647540;
        Thu, 17 Dec 2026 09:30:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:30:10 +0200
Subject: [PATCH v3 1/4] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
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
Message-Id: <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2560;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+kEZ4XOXWbtXGm8SaBjLmpjuusVrsczZlttc6wMxPt4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw9QV9R2JzVwnMfHfEsl8JYnsykSMYso4spA
 aVKF8984h6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcPQAKCRCLPIo+Aiko
 1WxTB/oDjFJiBx1U+ZMncwfD7xnBajsazxKa/MCXF0RAhRF8Bog/c8OYUp7ynhlmGn67YYFozMg
 FX1riSxcysmYGrbr3kj/Gd0kGFz0luyn2avZ2NCzGWqBymxTtLDMvWAIKRPcVrpU2Y0v3LqUjMo
 /vlIPYPavdueK1KuYrqoT5ZLQq3wbKVwNrdkZPAp7AXG++AvjyGYIoUGucKFwhASUhvwCNGaG8y
 /AecQqk+fVFjPC21dC/pkM3pQoTgYIKevLNYLvd9IJBM+oeHE1U2Gqg2G/LppElKMLpiiA/3wD+
 iA4Lf/qXOHVJ0laMlBMJHLGGkBirje5ZV1frtS/rTdwgvmj2
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b241c49 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=jbOtsAFOC8SzzrdQwKIA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfXxOGUkK8jxP2M
 TmIuhbnvuAV5UoPyryyRdxuxCMKUc0RIWSEcKvh5h4tEAcgrvmRscXCAyKpEb49nrkNv7v4RF1f
 gchK6R9kxNTcJXNVYiZYJn+8tbgcxZY=
X-Proofpoint-ORIG-GUID: dKibzsmU2Ee0iGLESWgKN_WNIvIUkyH2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX66H31xWrwAkF
 WHdhK1MmIDWCOv+dyydRHv1jWN96f9KsxvUr80FYDvC1kOi2z6Mxbo+BIk79Cum5gpQNGoJYc3f
 rW3VNDp2p/m5SATInSx4LQdLtKg7lf3T3COlu5/4U0Ix/n3PTWe9kqDMPg5MzkDi1apw+4YQCNB
 QhvKHJUe1F3K+U4cnDY7YjckgLc00s0R+fi/xrZLnhPgg6xTtxRvcPIYoONxRFmHMfhwPLtemzG
 DAe/K5iV0YD7ZMy3plf6pyN4OFP/XJxpDaS8ZOo3Cv1WbjzGAJKVruq8tPZBBbCEDIf4W2CzcUp
 eVWkG+D2210TDV56SPouWN+kan54UjLeVROkSUPkUcmPvC+oYvQ4ZfIImRWunssfi4XSyLF0GZH
 6/JGZ8/ODcSAiv309D/w4yO4Q1efJHbMgx/oIKDLowUkQKD5Rxb8MTsqLgkorntgYbki9EDXSW6
 MMe+7+TlnMwVfHSy98g==
X-Proofpoint-GUID: dKibzsmU2Ee0iGLESWgKN_WNIvIUkyH2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170069

Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:

  Bluetooth: hci0: command 0xfc00 tx timeout
  Bluetooth: hci0: Reading QCA version information failed (-110)

Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.

Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
considers the default state to be selected. Selecting it again on runtime
resume is a no-op, so the UART doesn't receive anything until the port
goes through a runtime suspend.

Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
platform") depended on uart_add_one_port() suspending the port before
registering the serdev device. This is no longer the case, as probe now
holds a runtime PM reference across that call.

Select the sleep state, which has RX muxed to GPIO, before requesting the
IRQ. The following runtime resume then switches the pins to the default
state.

Without a sleep state this would silently change nothing, so don't use the
wakeup IRQ on such platforms, warning about it instead.

Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/tty/serial/qcom_geni_serial.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..6b476b0471e3 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -20,6 +20,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/panic_notifier.h>
+#include <linux/pinctrl/consumer.h>
 #include <linux/pm_opp.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
 	if (ret)
 		goto error;
 
+	if (port->wakeup_irq > 0 &&
+	    of_property_match_string(pdev->dev.of_node, "pinctrl-names",
+				     PINCTRL_STATE_SLEEP) < 0) {
+		dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ\n");
+		port->wakeup_irq = 0;
+	}
+
 	if (port->wakeup_irq > 0) {
+		/* The wakeup IRQ requires RX to be muxed to GPIO */
+		ret = pinctrl_pm_select_sleep_state(&pdev->dev);
+		if (ret)
+			goto error;
+
 		device_init_wakeup(&pdev->dev, true);
 		ret = dev_pm_set_dedicated_wake_irq(&pdev->dev,
 						port->wakeup_irq);

-- 
2.47.3

