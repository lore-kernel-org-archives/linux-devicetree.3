Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826155;
	b=QCD0EpRNJ1YRMB6YFkDUjCsbtyJF9SXDjQya5StlYrjXnRg9TumSfVDzvbQRVl3GEGE+
	 MxGKgO+eZFfM7Wkgs6F3ofEhbMiCrD0vBMS2MtPwAp+TAigLeiNNDN1FUktXfVa4yx4Xq
	 Xkc7Tti4MBIrEDA9ekuAgmcHaHFmDdXyp3SMHZGPQOfEilALpZ4lvuvME1O4/rkS75VXI
	 3G05gvjTkknB++Be7pBw/gDDHQkRWbj/D1s2728FW9xgyki4nHpSBhombMbqxZBhhltmV
	 2HXnCzrqIp+cikC/E/elYIOUHziPhCD77L6rT2+9HIMIoYgu27Hx3F71U2OEDodAyVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oqk+FHjJ3L1dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=;
	b=eD88o4TdaJyKD8uUMRLJiR02f8SPrEHKNdMnmpleCHh5QlL0fEh3UpImvnTn02TPW4hK
	 Jj73sswRLgnK1eAsz9qmcZMtD5zqjW28gCRmgQehjHax24tSoX9o425psd72ZYXnYd/Xb
	 5hUxEcHyX+tykAfYkL09gqcWa+o3mibqUlzAZ3DqiuFFjdud7SUlTIiQi0uINm0omQShl
	 hnE9GWbdMkE4RguuGOveNPEUnN5xlNDyJfHaEb1Sw76Ph+inUMBaA1CGN0A8tiai4F/U8
	 CfcYFZaJTokfUsMCZ9Z++lVVWYfKVPKa8erXh/OiM9FyllgUg2+JiHttW3g5BfIdN9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpdvXvow;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDo14HOq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AAD606A33B
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0AAD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpdvXvow;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDo14HOq
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASSid3665756
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:22:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=oqk+FHjJ3L1
	dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=; b=ZpdvXvowDFIQ7HkjF8lO7iayqUB
	ePf2xbqryAqtTIQY1Kybkx8QrV0aGkN/n0fKW1tCCrf0LeXGgLSGoGYXCh5ITlS/
	re9CTtlkSVQuSEeMxCGxx9yCk2byl5CgS5Fd3T+PU1+SK0q30BPgVqNaU1dIKeFA
	6Y5MPnOc49g/4gtIEzlxB9wRlLG1nKrMZ7aoEC3KYgzZZTlwp0K8agRDgRRCwMeM
	fmYX5+/uos/Ilcw9+klRK0NuSj+M5Mxrhg4Q5GsU+BAMObjF6b/FHFsznJedLigv
	ObhziTEAnj57zlbL/TDtkWOg8lE5spHhGrFp5ynksBL0NhqPY4aGKZF8PUA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab0qa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:22:33 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04053e460so8453875ad.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826153; x=1797430953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqk+FHjJ3L1dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=;
        b=YDo14HOqOq3msmm7Ryk71VTWkeuFENmmwwDSZwvxuuksVmbhPQILlFgj3XbWtipkN6
         TXqmnrnz5qaLZTYPVQrDIh2hTeq/FVCvpA6iRrzvt5h9kgkcxWPp1A8wjOFrHIeDf3oc
         RhyHMlij5im0HKUYrXV4XMI0QyzrLCxtRbpeWTJ7k4U/qQiUE37i0xnLV/IoKPzHgME1
         QkQH4yMNxGIYl4/dYI/25ch6Z/L+lsPTNxDvs8UYJZq1cd4DDTQIu9ZBtXRlaquBk1Ur
         WM8F+8qgnr/Lqf0fUGsmlxkvkNPsYYLc1I4Kay3pIVF2IrBI11Yu7dvhvlNmGmLa99mw
         NwwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826153; x=1797430953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oqk+FHjJ3L1dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=;
        b=OGZV2WhGRbWdgQqaTyAbyIeXhCqtTW6pBICIaWXpkrqFqOMsABRohqDprEGVsToHGq
         aHq0Yvttb1QMgrBmvodHMAc0v7Tdz2f/0uTRcUWQLc2tYf7M3BH7AbdFBsc4BHPpypaR
         wZRA1LjEflohRAbEOzm4HiNMYsR0/EGKQ4VYsj47cDCO6b6wJaUC6p+zroVaR99LcIyP
         xoU1yVj9dlIN3iP8pVKcs89P9pZiNgqFL6S4JL9DVcgF7VnIGVKw7Bj0Xxz6kggrXeJf
         kP7kJ0DWBLl4Mty5dISm+4IdqQOFS9Rhcq1srGFDLifAwUn5of/R0Glvndp2i6mN0MvR
         X3cg==
X-Forwarded-Encrypted: i=1; AL+hErEBJawkse1jGUpsnsFihdGzfqMqzf1s0osB87pjmXl12xw6tXNGGr7WODoMnLJDHcbnndtCbvReC/X4@vger.kernel.org
X-Gm-Message-State: AB4q+uEi19BUjGP3/jXsqMpBHI1ScNvUL7Wq99wynh9zz1lkXbJXbMwz
	U1XgWTEjdCX5pNyegyDw7U24SJ3SnmCNid0XqIg8x6jejfNh89RgTWBTpXqv1sfcnWxF0N5NPHJ
	GYP3WdKoWhUuv/4KhsEvybxduvC8JT+wh6BrO/+urvloNwaESrn8stGGtGw88IZDe
X-Gm-Gg: AZFdTZd/jjirp7I71iD6OnkSWPoyyFL3umO4HmohkZbzWIdQEPyUVwAOLCG68ug9fgr
	O13jOCID21UUaFOI6RApWYxIOJIN+2ZZOX/7pjFpDF9dinyktEEQyB6IUzfymOjxtSDaFESvYDp
	j6eg5W1PyEUsDY7WZQSVChoa2uo481MsWsY9IrzPpKHtGeSMJXm2392svEABrp1xmdOp+GSDEwv
	NvNmrIPQo/vkv30chh4NnVBXLdu1Qit6jk7qMdT/TNrM3VHNjMjTHS0OliunAm1baOUGoY2O/M4
	v+VULPMWqUWe9rdx8SG6DuPCj36XR4BLNO2025CNeWwAMwynGTuxixj4RVl4cfsM+xmPU7edqJz
	SwkrSMFvxS6UWmDmYdDhKj8bZThgFdFkNG86XhazwBwD/XolKtJhFfLRIOBqYbKBwBgRzomBfvX
	74j58fKQ==
X-Received: by 2002:a17:902:ebcd:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f42c33e61dmr30489785ad.8.1796826152655;
        Wed, 09 Dec 2026 06:22:32 -0800 (PST)
X-Received: by 2002:a17:902:ebcd:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f42c33e61dmr30489405ad.8.1796826152212;
        Wed, 09 Dec 2026 06:22:32 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:31 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 7/7] usb: dwc3: qcom: Enable VBUS override at probe for default peripheral role
Date: Wed,  9 Dec 2026 19:51:52 +0530
Message-Id: <20261209142152.3389756-8-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196429 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=6vjEpHyq_EskaYpSVAcA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: fycD5DZIEqQz8wO8vRKgQohpZYe0lWRO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX0Gg2G3VS+XzO
 fS3r/iDimWvGGSDRQWwi5I4HxEcFx1M8tPtJgF2iZymbuXvMIsEneHVpzVLVS1l5eJauPVlFYoJ
 fB23ytqvlHwQr/ZQ2+NZAoUt6T8D8Zpc6vsaJq4LlGKtI6+emq7rUFWLEdpph729pkswZiLMqSt
 8DIGn0f+hzq3XWKg0SUiyUwIW4slkWIzUqiIPUZa+2WViyGSg3lalQ+GYoXdoIUIcswiaSudmaA
 M6GkLrgwhi/4XRIuo58rWJsEsyDZjKb+O6CoKvYtZVrr9a3Bn2keBAUCFoGc3m2S+QnDLE416kv
 b/GZww0vIpAZ/7+NlLjz2fvliXQLNiyaFEhZwDaowlV5fRhoyjqzD7Z/0MGbIjk5Vd+HqbadlXc
 2unDF5W7peruAnv+bVmcnjZRjM+uTewIgkOHLprCOMsRK9BK062RYbgeaN/vYCdQ6hAV1DQr2vU
 N4Ybu789+ijG4Jp05BA==
X-Proofpoint-GUID: fycD5DZIEqQz8wO8vRKgQohpZYe0lWRO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXy1zlfZLfL86c
 slPjDVDa1qJNJYeU82l+e/oJsRYx+/OdiqiQgRKmt5Z22+t8Ii//cgCeh3Rz36BdbzXH+HdCK7P
 9+ZQ69IqQPYcNyRzNAAM9u7cCMQZfJU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

When the controller is in OTG mode with usb-role-switch and
role-switch-default-mode set to peripheral, the role notifier never sees
a transition at probe, so the QSCRATCH VBUS override is not programmed
and the device never gets a session-valid indication.

Enable the VBUS override once at probe, after the initial role has been
determined, whenever that role is USB_ROLE_DEVICE. This also covers the
dr_mode = "peripheral" case, which previously programmed the override on
its own.

Validated on SA8255P with an HS host attached: 20 unbind/bind and 20
suspend/resume iterations completed with no failures.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index fa4a410ab7e7..61fd2eaaceef 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -1037,7 +1037,6 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 		qcom->current_role = USB_ROLE_HOST;
 	} else if (qcom->mode == USB_DR_MODE_PERIPHERAL) {
 		qcom->current_role = USB_ROLE_DEVICE;
-		dwc3_qcom_vbus_override_enable(qcom, true);
 	} else {
 		if ((device_property_read_bool(dev, "usb-role-switch")) &&
 		    (usb_get_role_switch_default_mode(dev) == USB_DR_MODE_HOST))
@@ -1046,6 +1045,10 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 			qcom->current_role = USB_ROLE_DEVICE;
 	}
 
+	/* Force the VBUS valid indication to the PHYs in device mode */
+	if (qcom->current_role == USB_ROLE_DEVICE)
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
 
 	qcom->dwc.dev = dev;
-- 
2.34.1

