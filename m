Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649579;
	b=l4ZR2WZ88BYxna/7mvtOEDNbT/MvKdf9CiESBgtN9A7aiC65sFf7xez2nobIizirpMqW
	 Tz/dQzU5xk8bFbL60J5hUhUw0Wz1anavbAv73yhvGqOo3Qf2WeVCuW1vOKRXVWsay7QLH
	 oa/6rv1YB3Sv9A79aUjrzkK2dkjdFlfl0B6ryLsbyu8duyHYWnTb8/atzIspKdWNfjHAu
	 NvKFYDUbz9hmMaCgeaa5Q+FhqTsPMBVUZywjreOPhxdcNEZ+Sb3UAK69ExrbbTcfLfTV8
	 1OuUJcsWFkrKUbLGpCUfpVVIRX7O+fAMYbPmA7G5Ds8OvL31RBnBpduE8OxbMiUvCeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649579;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mzGvZKLS0DmYN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=;
	b=LDtw38xXbkLh9Dk885fGBbsDH9raSB0O1KdVuKJazufN23HX1ipkmhCT/MxqKPD/0jJn
	 tjjYv6wzD/QOb1h7FMb5oah379Rme0B+1aTuhF8pOE/LelE5AxCzb+hY/VVfJyF3aFcK8
	 0HmTt5G3bB8axY4cgMP6k94x770yp/Qf6ZXvT5x3H6QYlf5CcJO8va0zJioFkhZrRt6FM
	 QWbAwqX9SsXQLT9hIYP0Wd6A1G1Nvd2WDx1e3nRxKfWSrl/aqQU/Zi5oYsZlVxwArjqWx
	 oplOoaqWCgrWcjJxXRgCSgRucnnzWVfZ+9Qhx0dAXySv0WOae20fBJ2A0lPKy6fpQ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WwWmRb8C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UrBNIE6E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720A3606A693
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720A3606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WwWmRb8C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UrBNIE6E
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqcsO3648321
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:52:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mzGvZKLS0Dm
	YN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=; b=WwWmRb8CxJrAksP5iZGt05O1ht7
	VH07wC7TjRcTKARyQaXygnCrul6pKN93pRS97GHbK5DMfisLLG2SKM4FYoAo8UT8
	x7UEQEtLaL48UMuhySarRihfD6zGPA54AGRGBDuetQwwfGmBU9PlwtqBEx6n3+OW
	KT7iLnfROEAbUBHmt2QHOTJM5Bo0LGKA1qgsAzqW9ThxbXvO4MMViP3/i8VJXsUj
	Co+HbgmiIL4BHLhzhU47Z5iGLbTWPFduE1ixhJicgVVVRr33Mfan6a0ml9mF9N0g
	WhuG6qLd71Q3iA+1VScwxYqjLaCMlXFlp4tx2jbmTwKMZ6QZdkGLo+6Q3NQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m38d1x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:52:58 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2e97cf962so544445b3a.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649578; x=1799254378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzGvZKLS0DmYN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=;
        b=UrBNIE6ESPpufvbZVaYFneBx34MriX4amFQW4MPXXpo4EjVMmm0mwoorr6GhqbDq9C
         gHtFOZfJUuMYnxxkuCJRli47YtQDX2vMvGQJpOVjB8/eFtV3rZYwADIKnbjJCm2Qo8Qx
         rVnJyVoCW8WdeP9Q2d2arWhCI/ZUM8I0zHvltqk+ELNdsu0rxrfHDMdBf/3Zf8V5qhRt
         IRg3bpcEUtUOK5HCp49e5T326W/vvpyehoW2e/x3V6f9gB8AN2udwM5UYxMApEEQ32/j
         6WxXy0ukp4exVvA3uuCOD1QvG2a6wwUvxNqictf7PHng8XdFe/3xaVtLiH9fqst36Phq
         BaLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649578; x=1799254378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzGvZKLS0DmYN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=;
        b=2pv728arIrTipPP6m7kg6I2sOQVVJmHqssIMbtvX0ueQ5yc4DSgcwudgM8nt/TTx45
         7D3Rth1L1Y0hsoaR2bP+lZr54+PZ2M/TZmQi00BZ8/MZnd5FTO959z6LnoOy7wOWlmlH
         Nm4UopyfV3tFuQrhq5Xcc1M0Qr85WImWzD99v4sGCGQ1/5hJmOd7XttiW/O/k9DDekvr
         VJxMDlgDO1TBzubUa03gfMmxcO83vnumDCGLcCLKmTZi8OhLDh1c35a+i5zZ98nxOBrG
         pIezUSwodEpoG7mvEJLyvILm823mOJGMTW+BAvqS8UJgmMp79OfO0gtjdnMPaAjcXKmj
         yVjg==
X-Gm-Message-State: AB4q+uGx7XxsWodXipQNZXL5C/vdgfZgagE5L0NmJl1tfm93/Fo7UrEY
	pefqQABTkI584Tr/J9WzLoAzOwVgvAXO7cM01kGHgNWDZKJfh9nUEJvFyrKeylbiUPym2+eZk6Z
	cnnb55szcuF+GFFex0m09JPY7XQQyIr1KaZTJgIvtYivXZJUkWRhE3b62cazwLT24AkkWksRijZ
	4=
X-Gm-Gg: AZFdTZc7yyD2uZDMujX55+dp+FHX2dbHtlvGHjlC9aLXo6JoJAELnI9lZsF3wHITkSh
	9eplIBN6d5LqjoVDT4CKv09g6hTSyiqhNEjs+o3haf87HIiAkpe84WBOHxFgjOX/nee9G3ewluq
	C7JXIloOs3gGzlcwwnbEE0J8mEUPxpy1QQSluw2l6YdeVS1BCBJ/KLSNxnovBfBwscRkMODClL1
	F+VXXpBck+Ba5b1cfMrGM85Msl7KyAc0x9oV9Y8XaoCHi1T3MuNWbYotTZ40x3KoDoawUIoq5sk
	E7jbDL997ePRBVNfEmv5fM181hb4cXUl9SVgCAKGa8Km7cEdb+zUcshmlHJLSAQzj/4Dsxdct5c
	gD/tUlerzX4RGnHKLY2hrEZ5tFE/xXcOtvf6RIu9/+2lfgY3f8CZLWuI+vryeCP6ofXBwG1bciQ
	UwkguA+JO7J31rEJh8CXcscCHaEVTbwwzyY+wJgN6rqBechE7kcKoHpw7GCBvtg+jxhI1fp+rbJ
	Xg=
X-Received: by 2002:a05:6a00:21c2:b0:8e9:301c:89c9 with SMTP id d2e1a72fcca58-8f274c10189mr20034071b3a.7.1798649577656;
        Wed, 30 Dec 2026 08:52:57 -0800 (PST)
X-Received: by 2002:a05:6a00:21c2:b0:8e9:301c:89c9 with SMTP id d2e1a72fcca58-8f274c10189mr20034045b3a.7.1798649577163;
        Wed, 30 Dec 2026 08:52:57 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:56 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 2/8] dt-bindings: mailbox: qcom-ipcc: Add RTSS client IDs
Date: Wed, 30 Dec 2026 22:22:33 +0530
Message-Id: <20261230165239.3626774-3-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b3536ea cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=_CERGKnfinuD59yQKzQA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX2CnCdoWWDU0E
 vpdMksZPiPMFoWIGhJ0iq53oCD2uAB53A5dcoriAcpINpCnFwvyBTHXDFjLr7fHvZ8RGV40b+Pm
 RwzC5RLBHU1RDwtsRrRRkJB5l0pcvhk=
X-Proofpoint-ORIG-GUID: tAqYCbQOVAKUTmIsnrQUwGcqDXWP_tVW
X-Proofpoint-GUID: tAqYCbQOVAKUTmIsnrQUwGcqDXWP_tVW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX2gWnHOVgCJu1
 eY/WCxaoHmoCKx1w/yDcMKs9yHu2TAVFCKtLeqfAJqA1dnw11FANxc91nbPqlFiq78wSBqlSW/T
 0AkPL2WrrcVyMLU4Cw7NkX1fsRa/4ypJqyrGxu0mNhQFqF59YcycgovKQKRNnNOAg38tDCVs21E
 74S28rsWDQzqmKjdHcu79RSETz961XeTiYi2sI0lvrKZ4nhkFBDgziXQ4Sv1eEK5xh7X7KnZsOu
 iZCEk1HKbUpnQLDaJ7PPndUpxEu37hDMWOLKSlLX0P+cpJYlXA+UhTGfma+VoAIMOlCjLwpWUYo
 PzwliJCmgoVNeZdTb8yaD/00Zq7nBYS8r7vZdwSxzRwjHnq9hgbDC2B4OtQdHVKaO0FXHvluyim
 z0mYqqfQzJH/L/Rbvjs72CZSnlx/b8c6RcgVywt+tvt55a8t1otQxbeTB+gxb0hl2ZER1va66yP
 K9xNUx/TWyezOPF1NYw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300065

Add IPCC client IDs associated with the Real-Time
Subsystem (RTSS) cores on the lemans and monaco platforms.

These identifiers represent the RTSS communication endpoints
exposed through the SoC IPCC hardware.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 include/dt-bindings/mailbox/qcom-ipcc.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/dt-bindings/mailbox/qcom-ipcc.h b/include/dt-bindings/mailbox/qcom-ipcc.h
index fd85a79381b3..b9f358a9b7ae 100644
--- a/include/dt-bindings/mailbox/qcom-ipcc.h
+++ b/include/dt-bindings/mailbox/qcom-ipcc.h
@@ -33,6 +33,10 @@
 #define IPCC_CLIENT_NSP1		18
 #define IPCC_CLIENT_TME			23
 #define IPCC_CLIENT_WPSS		24
+#define IPCC_CLIENT_RTSS0		27
+#define IPCC_CLIENT_RTSS1		28
+#define IPCC_CLIENT_RTSS2		29
+#define IPCC_CLIENT_RTSS3		30
 #define IPCC_CLIENT_GPDSP0		31
 #define IPCC_CLIENT_GPDSP1		32
 
-- 
2.34.1

