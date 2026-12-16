Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408234;
	b=KL5q/ksLm4oWZD6v44pAIR9RE7fGyadq3RpAuZ5mtJiySZUCr3bPO2XCHghmtmFIgBYm
	 SMWNl0KrSVQJyst+lofd7DIXOG8hrJFrrwwNjYvbHccuk6ilPk/RhydSNgET1RmYYLNKa
	 ckWiVgt9vCB8cHdSIYAmsTUW7RiP46gUoPArveowWLC0P3YFWslYVyFWZHd8KGhgQTD/W
	 wLVM7nps6AfxXCtvsMsSN/bq6mBIkXhrwZXdByELWsMS1JhLz2mtksou43edzEHIA2drw
	 A2H5h6+595wzEo7EJaHYYFsVaiEKePwS/2vSXrj7J/F/VhaJ6rrtPJxi679BWXZ6H3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408234;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
	b=SfNbJtXOR/+9K2d5Xg76aWmkMfLWpOlaG3Xx3Yz7G2cTHiI9nH5hqLKdBPrwKcH7zz/1
	 gSslaXmIviKmQlaA6wu0WRS9XX6NWAJ+tG6UoKoREWF33FyySSATrgOyOa1WwnxRMuw0V
	 Zc3kd/+EKv9THHHrL2T7PR3576VuZSOxpMK7ovDifsnGhJxHIlD0e+qu+C2Na3Vz8khcz
	 MOsermzRRRsE59EJdGHo5Bsmmtyd2u5BJPXEF2QIaX/w0qQrxcqQhVyI8VkM3mjB3H8h9
	 yc64Qfg4opt8XDWTZnir3iCZvc468+ddBm66TWkFvkYXutCNmOfjg3WJZ9HKRUgQDAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCg+iCE3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvvgqZ5j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620C7606A6BA
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 620C7606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCg+iCE3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvvgqZ5j
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7dKGs1573645
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:03:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mEdyDfpSnji
	Ni75pwVvixguKB8znmyWxwcul3WuSZHo=; b=lCg+iCE3mlqHTJxxtXnIUGOhrvr
	ouJloCPzP3OAF+9YqvWNJLXGerpsVlUwfW8btcskI9QBLLRgu/eVOGT33Nxo95dK
	O9t3INDW2K0Uo+MYVPpJ0uIUvaABh9VBKIQfGM7sO5J1DdkGd+pd8ymp5L/JTbaQ
	kyqJ4SdBHZK4MRzxRP8ncSTk89+IJrXNPt1jNHztD8WwbAu55C9urzVEiVIcRd80
	0K3miDoWa2Usb2XZQs1S+DlqLwb88lVpnp9641bQAAnAcr39ks/tIH4GcVuwSqD0
	3QIAPYNqaPtPhj9kPado9Ra19XCxWlxhxp2fk8cVR77OEKxvKC1/0s/K5Qw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8up93-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:03:53 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc10da5ad4so302417137.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408233; x=1798013033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
        b=KvvgqZ5jfY9Uz/+qlNoxTVzK7mHRv3KDqPSB/x8ehn/0US3EpWdKzHibgTZlhXPPrt
         UhgJiCu8c1R4MgsnhQnH4FgDlFfwN1x9wcRQ7hFaNICTNTHtFVA81ZDSa1ZBI5xBaS7J
         VoHJBEKifQfttG6ruGWD8uebnxRQO4m3wRhnCm9fOZaUVAJIUR/bA+8mNjZNNPJJJYGW
         FSEvWegXnTvsJudJxwNmrSUtwKPJMygOiVbvxoy/9jGCo2YNRMoldprsZq0Sl+ru9rJH
         IbC66MuTDzIrjoGxMoVJ9yVdzUIHqTm0zErpr3s5H2hESy8ip4oEoy3z1W7SPkW1s3E2
         llaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408233; x=1798013033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
        b=k2IqKH696Ch9NE+V12eZ51gOhUSARB9pnOSmMCkhUvIdoXu9sYMgUw9DEp9yxjgXZO
         BQoGy8LT5nPU+Q6Q7e/+TteWHWkeAdfYIX/xUPpU+52GkO+wTP0CciaT0+IuErm1QdMM
         CqCN7ScQM/qJK8ffEW/eOv/XuGesLaCSjzKZRVI81F8LzPMmwKNzTL2ulHDEKKgX1XKT
         nQne5788/NYbtp8cxWIp8Wor0KjHK2RcVZwbEOo/ZsaFBy8D5B9rM8ONTLcKiVi8aav4
         5WWCYDQ4PcHIi13rhFsKfDJc8ijGXgcDMmTiT8VctC+gvjr6Amk5ZPE79/RiJR+DLOoV
         7E8w==
X-Forwarded-Encrypted: i=1; AL+hErFFN4A2tyXqyzbGaKZayawPFrhojn+k6/0NdIwSACp8Z6SuhO+GdSVkfpCWk4063BJj1XQDwpX5bMeQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHUWtnzqGq7gGuWHl5FwnfQm5McDQTjbjNA+BS3pyNLPkkPqL4V
	IGqtfLuym1NNzQwIH2LTREeNCN0NZ3hcy9CPug4XCmjLU8eiFcnXuNtSW3Mh7d0s+g8HvIvvyfN
	RlKJCI60xtkaQYwccLynq30GXQeDXt+iOazXUDks3w2kbtKkfPPLlsKm4D/CiZGo2
X-Gm-Gg: AZFdTZeenVDgRjOMOgoyYfWOGB3iHeISceY5lf4rJoT1D0gLfL+QLzeBoab+NeqBU8F
	BUP+tabRsn5MfRtddQxL/GvX6DfVLwKaoAYqrd2TOQ6zkIx4mOxziOy4flFlWaprzeLjr6MZqPR
	1of4Eisr6wlHvjjIu4BfD4boxXqSavALB/YiPcl9otsDppMGUprwnhylG0nMJJE8BSLc9Z35APQ
	6MtGnuv1wlXawUozLhOHL9/+F5msClLLe0zljPMgIgIZKJQ9GV80lNwOFp9mFuM2O6jIusTrdaI
	zjGwObhsZ1Spn+Wd2dJZ3OJNWh1hzVIHmWMnUA8S8jdVrhQGMfBuYz2xr9JmZ9rLDiVuzvgzGtH
	TSFNGW8YMWBwV6+1tnaT95FffYtncu22XLivGOPGq1+Xn0Ydm625TtEPF5UVEdxp6FIKFxpSdcC
	U=
X-Received: by 2002:a05:6102:dd0:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7dbd25a25f5mr440445137.21.1797408232703;
        Wed, 16 Dec 2026 00:03:52 -0800 (PST)
X-Received: by 2002:a05:6102:dd0:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7dbd25a25f5mr440426137.21.1797408232104;
        Wed, 16 Dec 2026 00:03:52 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:51 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 06/25] ASoC: dt-bindings: qcom,wsa883x: allow one sound DAI cell
Date: Wed, 16 Dec 2026 08:03:04 +0000
Message-ID: <20261216080323.19893-7-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2245e9 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=OvKpkuo21zVkkKGiR0gA:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: 1m0vWXIm-EQAU3o9EEQ50tRt5tCGQv6d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX71kwiiK6X1K+
 mR1+SL1PpgjgTT5/nZNildJbc2XOw9Mxl4iEBbWr05Dzp4CKTJWY6M+/KvVoPiQqOGAB0RAMiAA
 QRJnMNd+EpIGzO5bFscJ4kH1eFEMhO4=
X-Proofpoint-ORIG-GUID: 1m0vWXIm-EQAU3o9EEQ50tRt5tCGQv6d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX/Lu5a7+tScI7
 BwTOHbdonzE/A3q8J58+/akGYO3V5RunODu/srCR5nLnzkZkcnshgxBC/t4gEABVXd6ntnLSpYs
 F13rUCBy1QFi4AvroFuWoaSE+QWty+5+Ex/Jti0IZ5IfzANM+PlgHWFn0vWyTxU2jxsnCscPXXQ
 4JOmqdgxOUatj1rk0YzvO8BlcmgJgydNNjGZpe9zNDsnffelJeFwf+RvixzV8E5sZyB7ycZ5EnV
 aow3TqA63zJuzcpSxZxN36viAjftHZtCCpoRC5TrQ39G9sCNH51BlGINlHVneXC3uj2BTbDg7Kq
 7avIcofmWC7a147vS1ejHpVGmdI3Vzm/kgbjsDVWPk3uF/IOg9xhaBs4aXnDT5ZYby4/tNaojlc
 UdKj3ElayK0PEReJp9q3kxyXv3y2p9q/7FSsPy2EuBfYhFBVDGLran/4pQy9N1LVEaoqDOKVS46
 FoFFYsbJfa4E/BSlEWw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

Mirror the wsa8840 binding: boards that wire up the VI sense capture
DAI must address playback and capture separately, so permit
#sound-dai-cells = 1.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
index 098f1df62c8c..c60b3fc3c023 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
@@ -48,7 +48,10 @@ properties:
     const: 0
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
 required:
   - compatible
-- 
2.53.0

