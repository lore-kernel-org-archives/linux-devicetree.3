Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730439;
	b=BHGEQFUqfKWMshNW5/PUj68ykvxzAckSUp9qnvevpUHqBNZOv1Vhp9dhUyaQER+R8ex0
	 ejr/rSlKgR8Y94MKQhhiCmHnTix5TrYe+NCaXWjjpRp09/Kqs2XEexjZ0JDMaIIlmfiAk
	 v60mhLu+jMWb9Vgd289NRblNG2T8ClQKUjsBJRjSudf2cD0uyE25gxA6L+vBrI56J2hcH
	 T+U2eGkjl7D7jvLbMGrSxYpJitbD2y8rwMyYqTQizCKDsrBCoan4hk6q82kzmLPkC7tNt
	 TX/8PchE8uvNv3iSOxyHn5oFfDwr2/WuVsiXE09fqnk0PM48l/mQI1dD92FvSjzDbrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730439;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=;
	b=s3nu9h0QEAL7njlBRQrA8wSyixvUjHtdLu1oIAVDJkjBcR7BzGoLiPR5zaxcmkdrDO3n
	 JTYNyiy8uBoGEMC3XYTFnna9rqePSaZyXsFoyAq39CxV8O00lQP+6CKkMNiMDEUaXMm93
	 sVk5ZrNpQoCVNM1OL+9lixbtgtrGmqRACp+E13hEBzLwcYul04ma//lYTIve76j+UjcVR
	 nxJqsMLltVkcTlrh2m7Ofi8aYUdwWkPDer0Dg94d0+9XWDVunQZWx/BQdFaqBNw+xleIN
	 7FIi4NFZGSV923wpyff7PeuGhVIZAo5XjMq0dYjQHRXPJ/Z/pSCAL7DaK6t4m9aNp+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3pgh4aQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PREPUP7k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638E2606A688
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 15:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 638E2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3pgh4aQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PREPUP7k
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCgEDw689498
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 15:20:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=; b=n3pgh4aQbw0ZvqtV
	peDGPN2OsAktqinsMZ5bHurI2KuRMnEV0OTQkF9ySeChz0y/Gp8sYa0wpytooIYK
	NhW11aRDQ7zBhVUnwv794tMbnAr7kr3opmxfoiZcfmsy73sN21wETY8oiVevFHMF
	dQTJ0Q3uJ5caAe4Lrh8S0SweNsqc5M82y7sB39Ffgk0xpA2D1hRwzFIzo7cnatgX
	4cV+OzzM+mEvWbdakBXon7VGc0+CsmdXB+3mxruE4GGkjtbr0J2vqZf0BBZdWULU
	8APIuPqphgnsI59BECvYUZ4ZWBx76ic7HMMy0tTO48/wAKuyKREhmG0gldjuNMCd
	iE8s9Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp3y0h4a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 15:20:38 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95446817e16so1445206185a.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 07:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730438; x=1799335238; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=;
        b=PREPUP7k2jvkqehjI3s/DYw7XBVin7ej/KuYQ4yqw/W9LfYivmXPZx4AkiN8ntaOT6
         3TQEfc/oj7Ih4mEPSigkA+3LqQgz3mKTWA7GAvqsDPNm3fQvsNw34mW/IDaN+cT2BGJz
         AokT1rqm4Ll/mMEw/Y85XHpeFaRgnmYXlCl9/nHT/eqEQwvxSNY1jtTP8XmDWamS3/Hw
         deifuEsxgpSIhXxNTkmqvCFQkbyrgcCWOjg7qIn+YHuiCoDTkgkE1Irz4djtIkUvYhdY
         +kWFmE069NVVesMFAYdocKJFPiRgbgVz+FTHAFrKmaGuhCQCZsGICh0BjHIPUL0gz5Wc
         0JLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730438; x=1799335238;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=;
        b=YFBqyn64GR26rbgfWgzUq7/EXIArFJQbGqYS0atDRxIqe8/z95/qOSWVyW5DE3sNTu
         7U+c+bPGUB/KRAthAbIr2/Ne4XVrxK7IH5UTtq1FLua7QY3tGVCgXbYbexouni1syvHg
         /gyZdZD3tx+/jf9SULCaguSOYfIF5rqXfji3Kof1tGsDZrZuHUhnj1B0TIvxbFR0nRhf
         bir3azVBcDw5Beb5VkoNew/Xz/yzGZRPr4XQM5oXqP22qYf1EcQ2jFiULqmqnbh0ekXP
         P2rC5U+XeTQyEw/ifN8CdcqDbiUWqC04rGxiO8SMfsgf2kuI4THhfrPkRdtoqfip6rBc
         Y/FQ==
X-Forwarded-Encrypted: i=1; AL+hErHKUzTsZEwZ5QVsOvn8v5f8MSYQnD/syqnb9p6iI26hdF8X/BafbsI0uonIUgL3ciqioPFc4ZnJ92ox@vger.kernel.org
X-Gm-Message-State: AB4q+uHdmXMTOYmoRqsFzZg1xfGBIoikuDqlXgqWl38pOkow2Gw8ghW3
	ghSc4G1tqaZ0JHhBaROqnATpdvvZxko5JiqUg4rJ9QrKdTew+R58RIn+e08qhdMi++Q180+WjcF
	UyLhR38I48SZ6/Fa5wH9GJAs35L8zICVkqLjip/6HzJ45Wt+r/ZCpehY2D4EJz1FirWg36WK1Fc
	A=
X-Gm-Gg: AZFdTZf6EE3bC96bk9bJ4bb4EkuaAzBsKS7cRJyVOcAgAMTKHU5DHV5RkB2w5vCbc/V
	iT0MtbSPUcGI8EtyG0tHXlClBtkudVSnc/zricytGhSb/LZQhoGgjN13cXUPEt1lvC3YQEt9aLt
	CckvTX+h6D8fwFwTpr9UOyKj8dd5utT9bXWeDg0nW7WUcRNBtqj7SPNEoE8goQoVpUhDy+vf/77
	IOVQDEUDUskksL9PTYTxhaZWKMa/KNhxHafvtVa0FkPm14nQyo7k1nxnLzSYguDXRJRXP+7NUaZ
	vZfsDm/2EvjUO49djcRxU42ktkzkMCWksQPyQPr4VY8Ym3ZDOCjhGk357M8zEJMz4Of6Clhh1hK
	2A96uP5jwCd7fj5jJR7s3bvtBOwrmqEVX6Y1foCon9kUBRwg/p8Vv+UZax1zCx+LkTAM0jMBMkZ
	tKHJOnoGUWyhf5uE6dYsbb0Va6helGFsVJgEaTRGfLn66EHTLlEBeEx+B7EJQf7bzxfFxwKi7V
X-Received: by 2002:a05:620a:4409:b0:94e:49e3:6df5 with SMTP id af79cd13be357-9562c5d0e91mr5046722485a.67.1798730437765;
        Thu, 31 Dec 2026 07:20:37 -0800 (PST)
X-Received: by 2002:a05:620a:4409:b0:94e:49e3:6df5 with SMTP id af79cd13be357-9562c5d0e91mr5046716285a.67.1798730437172;
        Thu, 31 Dec 2026 07:20:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:15 +0200
Subject: [PATCH v3 2/7] dt-bindings: clock: qcom,gcc-msm8974: allow a power
 domain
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
Message-Id: <20261231-msm8974-usb-hsic-v3-2-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1172;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZHwuoCpoiNuKu00kQDGcJkJEeLjfionfVxsBj8CY7U8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK5JNhk7QsLeKgXoiyiTu/guRhQXNqCbE0Ac
 /qDFK4bHmKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyuQAKCRCLPIo+Aiko
 1b/WB/9pFupD4Ri/1vWh3vJU3Cg7o5pbr+pB+yQTKd/wpvpaQ7hQ/dTYcOhxf5z+U6z8LqneIJF
 B9ZRfeyQy/UtpRApI2fJdQy/7NHfGnecXucV6LeTs71JpZxHLULfFqwIRGLi7AS5gAgE8twQ3Rb
 ytvPX1bw4ZCeXY7h+RBWFwTbr3y4PnkzRzlLdQ/bEmhOrpFZNxL0PLWyROVVwic5l76zWFutvUm
 SKG4UHlRf65LVu26KjfqCGxtbIc2l+ffs7YN2Qe+HQpj4fPHosZ8ayFYK+03DoHZfpGNepvl4va
 3N+ZTiDnSXem0pWgK5xN0flj4ltiJZ/xkKNvQJ7/TxXGFoUk
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: _YjNDfnsv6JHQ0uCW8Rc7L6dyBBmisCk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX+WfnexKrqgTc
 lR7YEXLikumQRY/qpod0j57C9qlmKaUGF/zMRcw8Gbzx2Bnni2M/FK+KJq+uPR+6honlFdyRqu/
 Wv9yunSKDKH/dqP0DTNs0ElALd5YNWY=
X-Proofpoint-ORIG-GUID: _YjNDfnsv6JHQ0uCW8Rc7L6dyBBmisCk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX8Kv5uqNG3byF
 KxPKSRk/iFIstGOq0wiJHJrp+A670Ebwf7sLhhLIyXeSgTRxXvcbPscc7ldK9PT83BeyFTaHVsk
 72eMwH9em/R16sqMS+vwZ/I/2rlc8f0IoRbinlisjAywo+JgNEWwMwAR56Aeuds5c4fNKlsY1QD
 HUzwp+raCbTcCHqCJFTvmkc7gJJqRPP2fK4LKODcaUky8ndbf1LBrQ4WBq/eIflYeYkFOsPSGA7
 IjJVXoC++YMz+tzVGEvRvkfdoXpCTMbDyXT8IT1n/Yrv72c8FEdG9ZqkdAc7l3RujModH2webfm
 Ybht9lBdd45ZbldPOvzRqCz3UDuVRcm+Y3x5nKSMTxkbs0mjX1isIR/epKIS2SI5MHj5M13Wc6b
 TiX+Z3ch12Z5ewAOW6JmZo27+IGknebN5NR5m10tUagDZX9A2aI5g9wziOienpvVKdTBas2vwqC
 2k5Ia8rrfT4RhWAlVHA==
X-Authority-Analysis: v=2.4 cv=IZISymqa c=1 sm=1 tr=0 ts=6b3672c6 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=N-hMMUalJ19u-V0iceUA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310061

The GDSCs of this clock controller sit in the VDDCX power domain:
consumers of the GDSCs express corner requirements (the HSIC USB
controller requires nominal or above) that must be translated into
CX votes. Allow describing the CX power domain on the clock
controller so the GDSCs become its subdomains.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
index 378dfe7854ac..7a305c6298ac 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
@@ -39,6 +39,11 @@ properties:
       - const: xo
       - const: sleep_clk
 
+  power-domains:
+    maxItems: 1
+    description:
+      The CX power domain the GDSCs of this clock controller depend on.
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3

