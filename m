Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118797;
	b=RVuok8Ui1Dj4gQ/Sjzej3gEhWUylRLBJCrkHUvvYYrV4kbxW/9SFVG3x4Pg5HiYYxj2o
	 28EloZ39U4YXr6tU7Ojv0bDV524TsFvu7pg+4CDuwiMm31YU5zTZ+ygxXSW16Q6R0rKoo
	 6sZN+11Go41mda3lsoGvuwoxzYrjaGVZnSJzEDWazBFje3vhPcSikV2ciKvgx1EgdHPPd
	 2c+FinHpwfN1VZQXvFwaAQoIbSx9xFEsWb33OctBpdLXseK3Op/dMlTIASgVXC+HI8TP2
	 Mtz+Pg5BHEEx+VrbdGDk1Kfil0ku0iHw28uEFrqBkPeAZXJC+lJesNBUcYqSupGwEZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=;
	b=cUi3+8kdQGyDtMlsSbFeBaCLRUvxwM3pEiJiSnp2eYU0Ld+MKd03vUQCci/6Bqk+PA1X
	 Yrr3SbmFnnARnKRecDrV1vi8ZIwZ3VAUFxEfbApu0WSTZTSHwaRQPN7Z/xPHfiE81cqo9
	 D2KmQIZ2VMwr9LQG6r0thYyoMfR3qZlnhvptnR3sn/+WWqG8kdxhbe9PLGG0nOimQh8lX
	 MrOseeE3Ri4lHFYw94fYPGjajANNBk1+zjCBRPmE97t54bPKZnab2nmjko4psBeu3vEpP
	 PU4bb/mreuqwQTVE0cKKJKD0BKp1YyxdMUL0aSiDlsQue2Gpj3MIbp3tEzoNPjMWtAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T+p5PvG7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cr+Tm1DY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D734606A338
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D734606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T+p5PvG7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cr+Tm1DY
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3rdl538122
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:26:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=; b=T+p5PvG74yfZQgVo
	pU5nYsl9I4LcakLWKnlEi47AjtBZA3O3Kwl2AT3Zm0LFlkADXXD5FAP4IWtlCL3z
	13yWnJbicjSzZOVZNOuSiEWgzSh2rCDY9M6a+/913wv04DSntGXKI8nz5paFUYXz
	fPlcqI6XWEZB4X8yAZPnV6efz0n8EzWFkKKexDls4erjGfFch8iJg2rt8YnoEzEF
	WWdDnwjJrpmI/1vsEhlEetxlflJMiFAlcpaXWa0rJPSXBSZEFnMhcKLqwZig9QQA
	k6CdO2uyfsfsg+Ycq2Of1QvneH581AmS0ZFdeTUIEs9B0+pyY8FOvAzayranhIvC
	civ69g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcuw56-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:26:35 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb8eb1aac5so1940301a91.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118795; x=1798723595; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=;
        b=cr+Tm1DY2OA8qO5YDty1gmeYLynP2gn/C7iAK7Vlt2eh+sRuNvkI9MekmAUU/nuD3i
         vrq8GRKdwkwL3qZzwwjDXOJZmPo2F5PLvVYTKkU1YKmbzvEwco4DXfnpldSAgTkl0rpe
         xL9I/hjr7HRRGTpSc+g/8PNjtCsGHfK0Zz7DL96typVH5t1YMohd4jBMComFLMRH5xmS
         aktN5Q6zkGRC9MSFrg87LQZ52uW40KIrYdOFb0iGqerY3hQa5rBL+GBR0JtdQpuboCmz
         x5CXhNsAUIOB0BYOqposctOV+P/2IJVcQKUhvIuTQVpYCjdY26RfenHRGxlZJswQ/+PP
         QaIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118795; x=1798723595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=;
        b=aCC77Z7EXWH26eWSlKdEvaw2TihbLD4eYHU+xAv1DkctF2FC3UyOu9cI5u9aZeEmKW
         Wy81ubaTA/fL5J04F5Y76/AbF/Ou4evX/Ef2/dkLeDIF1sDDiHZ/TzEAQlZGIKoe4/sc
         UpD1LTHmvvk2cUBEgaxWDJOhGeysFm3s5/KpoZPt6lSmGu3QbhSKUrEAMCATxAqW6b8x
         0Ax+/JtUyfaWZxRDFgmGJYG5K6kEgjA0cOmfY/9uWz8/dg4jPn+4KZc5QiCSrHoW8kjr
         8BHeWQyx3YtQEobOGd2DYnHzZMQTF9//Kz//MQ2ACgJlWDC+RwR0l6wpsekH0PaWwUbm
         +B0g==
X-Forwarded-Encrypted: i=1; AL+hErHxCLPOSUZdNCUq23/EeOHAskAxoOdE/I1dmQdrCSincyqM3tk83oFmw7Hs+sVm2oDfi0Opum4BvA4q@vger.kernel.org
X-Gm-Message-State: AB4q+uFABidzfm0lo7hErQ1JP8l6Ztk2HF6GD6b2onIDUkrGYYtTTwT4
	90f/z53E4lDWy2nVF9u3dok3Dv65ypwE68W0+DZMvecm0yptdJ4/zDav0YhnEr/C9Sqedlz4rgP
	qs0VyvK6iVR7EoTOsA29ODi9L2WDs9xILg1XqvchzeXEib5mSjW6kB227zDbmjxId
X-Gm-Gg: AZFdTZckJvhaCkNHzj/cHxh+4iJNgf5W7gttkmovkpisBlM1vGIP2jzc7eHDF/lXy1K
	my2naqGJUbeid9/oe+D1WKkZJzodPDflR+cQtVk2cRAmRecezHf8A4iBJff9Tl2X2NiBBF46Rdn
	xn39LtmhkRJxKzOMK1bNhy/ICyBJATwAa+pPdtVUsQnnvoc1OcEhpdlmR60Cb6gX6ZJa+8yrR6h
	WeTBdXMshRz+rpC8I8GywH+L/IVlqFmRmXd2hYB2aV1EBsf6AvJIxVdQAQx0D/ExbDMKuJbGcGJ
	TJZJ8oKr1JdM0sMaShXlZIuSIPHr9RoCu9C6TKg+b0dWCxh9F9TBq55acwvYn1GkxFmKg1YmGuY
	Ba9694kawCDwskvEqz1WQg09CBD8Gl6G29IgnR+MA5YyOEXdlWPuGZisEbYrlzNcB5aCO2EAvlB
	bOB9WsP3kZGyeNmavq2GPf6JNNZ26wzUQ4o9cB0b57rYkFEWTzupMVffeL5wLdyUOCmoUgBH9c3
	47J0lMFGw==
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr7197024a91.8.1798118794947;
        Thu, 24 Dec 2026 05:26:34 -0800 (PST)
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr7196999a91.8.1798118794284;
        Thu, 24 Dec 2026 05:26:34 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:34 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:55:52 +0530
Subject: [PATCH RFC 2/4] dt-bindings: mailbox: qcom-cpucp: add channel and
 region encoding macro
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
Message-Id: <20261224-mbox-v1-2-23822f62502a@oss.qualcomm.com>
References: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
In-Reply-To: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=1314;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=lS1p6aHLEfHk28p9d/ol5vjYw6CNpIKHC/+O4tDpiFs=;
 b=Ex1ff+vKAQdGp+bhV7svNjkiGvRvKsfKb9yQ5RXF6N+rklgjraqi/0zhNa6W4hly//JZDyDcJ
 1zukVqYwgD2BvQllMnuJc78bmuDsCRU6v4LbVlDUu6Pzfw3FORLTQaV
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX++icu12/yvck
 OHTppJS6jOpEuqfak7zl2kQroDUnZmnRK6koZc8geM60w2llZPthizMVMZ022SCMbU6pWj7BluS
 TuINNpAqDufazIJPrVwPEakufuZ1BC0=
X-Proofpoint-ORIG-GUID: Wu5j3Gq0EVXWedXQYflD0MdZwdX837qf
X-Proofpoint-GUID: Wu5j3Gq0EVXWedXQYflD0MdZwdX837qf
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2d1d8c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=p_bnyQuBQKFXe1mSOP0A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfXwoNE26ZilzDV
 L+8OrLrsaWF8OnT7ptN8D3/RqwiGbbwTpuGATVvmG7q88ej9XpouWj8iPx1386F9V4xSgv32GdP
 3eh1FltWchar39Kss9ujuosNRXR6Jl7n57XRcFupDpVV02uJTU84u4grATX7CKXsyFyp4/FN28x
 THLIuouQQYhGTbqPUGtGKJTHUzQ9lvEM9T659s6ZIwQD8atgwWpzre8TiJNy8QHf8XhM7Pr6PFr
 Ac1Ymh7e53l/EcyuuTzF/gwDgZdNa4lrvTYw6vgNK2wJ+62R00KcRWYZC+oFqgfXTnGYYXJNDy0
 xyiJe34VnGcdOlTkY+8IasuMUQxYEuKVn9cWj1Hr2CxMcvdE+cMvcayN+lfRAR7IVc5ejceog7A
 49Dgif37UMIKI6h6Hi2jX/Krmqw604+1mQLbLtf1GH82Te8XRkKYuU1o88H6alvBQIMKUg246Yy
 9Df+Jy0W+B84f7pBKhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240053

Added macro to help encode desired channel and region.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
 MAINTAINERS                              |  1 +
 include/dt-bindings/mailbox/qcom-cpucp.h | 11 +++++++++++
 2 files changed, 12 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 46c416cadacd..d4e8fad2668f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23117,6 +23117,7 @@ L:	linux-arm-msm@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
 F:	drivers/mailbox/qcom-cpucp-mbox.c
+F:	include/dt-bindings/mailbox/qcom-cpucp.h
 
 QUALCOMM CPUFREQ DRIVER MSM8996/APQ8096
 M:	Ilia Lin <ilia.lin@kernel.org>
diff --git a/include/dt-bindings/mailbox/qcom-cpucp.h b/include/dt-bindings/mailbox/qcom-cpucp.h
new file mode 100644
index 000000000000..8961d9e3ff9e
--- /dev/null
+++ b/include/dt-bindings/mailbox/qcom-cpucp.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+
+#ifndef __DT_BINDINGS_MAILBOX_QCOM_CPUCP_H
+#define __DT_BINDINGS_MAILBOX_QCOM_CPUCP_H
+
+#define QCOM_CPUCP_MBOX_CHAN_MASK		0xff
+#define QCOM_CPUCP_MBOX_REGION_SHIFT		8
+#define QCOM_CPUCP_MBOX_CHAN(region, channel) \
+	(((region) << QCOM_CPUCP_MBOX_REGION_SHIFT) | (channel))
+
+#endif

-- 
2.43.0

