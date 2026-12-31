Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728849;
	b=D9tHfiJOBh857MgIMx1NHF6eQNTPcIqzrtAY3TPUwfQNwKLCEhHxWcbK+DvHKTDGfYbc
	 8yTLrP8uK3hOXWhY4E6z6p8V8iTIcxxad0EtdMnmkXQv5WWJ8FQnorPR4OtyIFjIjpuqg
	 VeQvY7BA2AF2Vn3LiZLT6PV43koiiMJs7JyLqrZQ85o26lsWhBStszVuZHmzw6SCYviU2
	 FomPKsE9wrfaz58yOoWITOHceHxkvuNZ2Ady218xVap+mOYFm/dHgmzSWRMf0zLayIpxi
	 52KuUgudJvhDvoSAjBEysZ3aBZsQFVetQLskIAFDcQqlqA81Ykf7Ny9oH6/0EfB0dVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AFVNxqo86HL5hWOS5YCiUV0laHeglxve8MjtPlLg7ic=;
	b=yXk1QrOk716zSU5LNDQ3ejjqn2FWNllUAA7Uwx/gZ3kECLXnnp/dZR6vGdNznl0MmPv/
	 h5zvF+coh5BU5zXPMO6Pj61XRCDhXTtD9IrMIXD0o29ojByX/3+fjj8AlzOM14f57Se84
	 tbJzWv2II+mjuQ77fbSK8ZdmPQV7g3+LYJsHd3AFnkyIQ9nAhCCXuwuP64/TiTtegfnr9
	 ge0VHjfb1+ADCU1G5Gzh9rcB1kvt1MFzZoHrJAHPRPxrZQYUeCh3N+EVyDNHbXvZ6tGyq
	 Yu9S84l+VfvWVkIDohpc7DwQlq6/IY16U02gEw/Vgr+XXt/kt+VjpraypFY4XlSBNog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l0loL57z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epVlAiMo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5A0606A686
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5A0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l0loL57z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epVlAiMo
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCg0wM1027485
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AFVNxqo86HL5hWOS5YCiUV0laHeglxve8MjtPlLg7ic=; b=l0loL57zyO1/KMa3
	k6CjcOTu73k1UJagRu2iF6hxpJy8Y+ZstDYb/aBbkxjaFj7pPh0RlZBFVRF5Ou1m
	WfuaTneJ1K4Ji7QZbVYLXaIDL6chvb/bQNZck26WttSBOazW+Ygz6eYJPdmZgAy6
	vi/DiwSVQ1HaOzsf0MVP1iRVYQJHH39QIC1RLElwAcuN1/66Moriys3SWJXo0oUb
	iTgMQWQqWYM2F8+1Rl3KUtAoHRWOWZEGOBXar0z61mH2I2o9trb2SQnEqjlWpMsd
	DuXqcQpYnKS+lh8iPKl5kgfodiSY3+fqdZvpdbyzs6MEL+O3iZh2jp41ON7a/Wpt
	RQDwhg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bxa4ew-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:07 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c91069873so1482211385a.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 06:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798728847; x=1799333647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AFVNxqo86HL5hWOS5YCiUV0laHeglxve8MjtPlLg7ic=;
        b=epVlAiMotjacIYU3BGkqQuFm37wV5ideCLRbJevoM229HOoaCIJn8HZl66z186Qab8
         b0JMDIcp4XcnUIADmrOsW+Bt8USspJPSQ6NpOIDRgHy7M4zZddJDUg2bIeWeSFDlnrxT
         bZRf+y9IFK8SQRZ6UCNX5DgzyrUWY9PWH4DY2q246YJSGb8oIJzq4bfNZl9tqZlTknVO
         ZNflDdn90inFP09SbpzdQ3fL7aypTnTGw1dGyUmiEacLlpJShIyortMGHpRrfFezTgxQ
         54ni0aU9Q5Pt+imZhEqhfcy0rWc06gNGRKr98imTIWAFJwR+8VJIJNBqlCWl/qhhyNPX
         wsoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728847; x=1799333647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AFVNxqo86HL5hWOS5YCiUV0laHeglxve8MjtPlLg7ic=;
        b=tOI5y/DJI8htsmz7ED7scgrcIN7uL1laYljgv0REVJL2UA/OyeJ1meMqjP/sfhp4GB
         Czgg1pNP/UmTv+OiR6h2u40IeiiTZZ4tzlKNa0i1hCi41o1SrG6a7ovcZGTU5djBwTOY
         anPG8D8UcvxhOGQZLsquMyMROI2CHh3fNV3ifSw/J+7gc8AQWsDeQXszFqp2jWPXUA5C
         NqQoFQ9WTjgY3/Z8XnPdC7IQkbflp4R6v5Cq7tuKAWr5Ofm1a4gxWasqfQYLBnjiimYv
         LLUT4QKQj2AX6ieMd91cy2YTZQIi4jGKUcrFoYyxeeQAV4HnQTXCWi08CZrUFs7IEGFx
         6oJQ==
X-Forwarded-Encrypted: i=1; AL+hErEZXv++eEq5S76qFzmRzS0JWquLrQEj2cnk7ghhcyVAd5Lb1Qp/bZGualfLat8WqZiJIWPC9A35GXgd@vger.kernel.org
X-Gm-Message-State: AB4q+uHxiyrZA3GVjVq9BSu+rvdjQw6X9zvIjXHcILLTGUDeqMXUWavU
	Lr3U5/X8eaUx/Nkhj+Iu3Kob+qdNJBCE3DlJ4zaYfjsQ3AJOPU0tbfpj1TOda21+GULA0I1mBU+
	A71MrOhgs8oFj0fpcg8OQon6oYHdD+KTxJhVL4VshNOGy6Iat/Bp5tm7OleAhw3AM
X-Gm-Gg: AZFdTZfi4DV3mAYeldgjXBG1WRKdQvxrwl2sKmM4mLkGntvmu+9yBuo9kz5IrUVyUPS
	CXe9fLpPbKa3hYvj3RpnlzEJ7Ii5+wOWEs7qzHQZSuvQ8aXlM05hAfrSYUN9hY4RCoZG3kgRuxE
	hld7yETTt24RgRqu2zt/eqB2kfy/VaO82JWsF8fKt6HrNq/8bQXswBgebTtulnxjKsyLQoMNEpw
	8Nyxx2LdrNsBAgfy+QhOAPXFpMcMOtygusvVHgNkK1FPZzEeINrA1qsZL1ORNtyzJQDEtAbRXYq
	BqGSyQnu6+edhyuxkKmXrlVEpRd5mPN0QyHWv+H3Q1xGllgAJpWbPnQoJs44/RyLL4Inn74yKu8
	CgP7QYdSJMQuiYxMrxFE6MF6nKlFnuoYGKlmRiGH1lxxntQL/ykguBqAyP7h5SjVuZGYhnzg+/W
	WBjyEsODDkP+j9XF1x95QgEDT8U/ROaFgydE6IDsYfbHfrXZAfoJWVlEpdil4+8Z7wBTpk5uzq
X-Received: by 2002:a05:620a:46aa:b0:93f:18ba:bf78 with SMTP id af79cd13be357-9562d278ec8mr5827613585a.69.1798728846865;
        Thu, 31 Dec 2026 06:54:06 -0800 (PST)
X-Received: by 2002:a05:620a:46aa:b0:93f:18ba:bf78 with SMTP id af79cd13be357-9562d278ec8mr5827607285a.69.1798728846257;
        Thu, 31 Dec 2026 06:54:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58426571fa.26.2026.12.31.06.54.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:54:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:53:52 +0200
Subject: [PATCH v3 2/4] dt-bindings: usb: ci-hdrc-usb2: allow required-opps
 on qcom controllers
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
Message-Id: <20261231-msm8974-hsic-chipidea-v3-2-dcf4819fa96f@oss.qualcomm.com>
References: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1266;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nBh+Kw/xKV37u49LxpamrQlEjs7sohb5dbqkIPMgXp8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNmyG3elHqvU8M1KymWZlpoTXgI+50UyYNS9oM
 Fbct3L/PvmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZshgAKCRCLPIo+Aiko
 1SIcB/wPrUw004FPR9/XRDWo/VChwwXmCsr8lpr56o7JUZJ07T+ZfJXG98o18/1obrG/jaZRy4d
 oTHuWTSx80aYRGRtW6HzNVdjq5XvhgZc2gnlHIHYdhkvxThEynDTNUYRNtx69uc8BgcT8l+WCYR
 6+mwf0LdsetvS/yL+RnILJAY5O3jGXNN+M3d9kZdiT5TOpS8PtbuuqkliiIMjJwXhyxKKUHr+KB
 AsmtG53lIpnAgSHi6Aq9zutRBb4+SFOKXk0m/3WWcQIjilr8GFcfMH2Qd/6HmHqg7CwihOTNdHB
 e2r0HTQU7HY4XDYXu+1Hpl4OF64UK3+HQfULAxiORwxRcqCt
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: N5UJWxDKB0Rj-VS-qtjvl6n-n4JUIvQz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfXyBWR2K52BAAJ
 hBBf2v7I3PiVsaVmHaBU3dQgSRZtCc461JPpH0FUpQnrPoahn1Rfckca529FN+ESkaHEnL50urB
 u44i2IlmNaXyWEXkemcvGrqrUQbBfo0wYAxbVdunhQUIPTuGvF3RrcNptXw6ACL4rZ0wHxzgBIm
 5ZZ7l+51KH+CVZUWiXOD7SUyvm4omThAwGOiCyVKgcs4U+xhzr+4oDR+kYbulGZdSMZ8jWbF+o9
 Qa5ZRamUiywt/TbzDsGZRduDBJ/vG6/sAjXi1jxF2qIIt2RvbkB2FVIA1laNh7hVPaq1Yg3bKEF
 MO6+NMRCILjSo5DSlMilCibpGOLPm/bhhRFR7WEjRfZdDo/CQVcl1fgsIJZh/ZEvHwwzwUTz0Vk
 znOXCxw6ImESieR0q+oStfv5jIw2qX1Hf7a0XgyMuLIolofc/tDQnnJyaje2y+vfTBBHo/B+vHw
 cVCSsME22cUWBkcDUyw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfXz3CBh4W/tlXs
 RAkdtPh1N59cTK7NQrxbzYcJSwa9/aQmPOlJYlWvmsTQZ8YQ5dPJFzJiKbOPp9xbc8YohhG8kSi
 WmHpX5UazGGXqyy+lsVTbyP7kw+wybk=
X-Proofpoint-ORIG-GUID: N5UJWxDKB0Rj-VS-qtjvl6n-n4JUIvQz
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b366c8f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Ug16xfdrUYmxLGc8ajIA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310059

The HSIC instances of the Qualcomm chipidea controllers require the
VDDCX corner at nominal or above while operating (the vendor kernel
votes the corner from its HSIC host driver). Allow a required-opps
entry so the corner requirement can be expressed on the power domain.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
index 54c8fd070b12..1d100fe82012 100644
--- a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
+++ b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
@@ -55,6 +55,9 @@ properties:
     description: A phandle to the OPP table containing the performance states.
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  required-opps:
+    maxItems: 1
+
   phy-select:
     description:
       Phandler of TCSR node with two argument that indicate register
@@ -115,6 +118,7 @@ allOf:
           maxItems: 2
         clock-names:
           maxItems: 2
+        required-opps: false
         ulpi: false
 
 unevaluatedProperties: false

-- 
2.47.3

