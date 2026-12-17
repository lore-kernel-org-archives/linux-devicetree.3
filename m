Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479812;
	b=YvNPMvxK4MLNZt+bQ2QL0ploe8viKUE+Ip26OC+mxp9OTWMPX1oQYh+VpbuDtjS18GU/
	 WREoMxMD0T82MQhcttvl2vQlUSo4i7iXbp9HMhEsYDgr/AL+QE4+pKWlLfSlX0n0uY2c3
	 G7beuiwwVckEOEHxs9G5eX4j6rt1NGYDVEGOObWNt+homcXc75AnvzQ3CwGei5cSSWCZx
	 X9HIE9sdKS2/MO3F3Bonl4iFW3LVMqaBC0lgdyqB5AP2w5+LT3ZlKVUJYINrOmQ60cVBU
	 4wkck2i4xBha953WBpdh0+RYV6ZD91tFvqgjN7x1V8Ibpv4c2bD9QXvUvYYcqLqIdig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=35Mj2Iljd9l9WyU63KGkY840ql0YrABroak2t9bFlWY=;
	b=oVWGc1MxESScOf2dqsLe8c5CiY4iOqRIQpRcW2Op/0jpDL2iZkD+wri/VvYw5j8XCHvR
	 f8IHF1OjmaggN2WMu/rVMUSj3x3AZtJeIIfSZfBgdjx0sbc6cKkYheI94pSDiH7dwOFCV
	 GtHxMCHp8Zf1WDVj5Ho1Qe8dR5Um8xzV2o9w8L1UyaNEaBRfcSdPZJQSuPDO69ZvQxZjI
	 Qkjjw0G+B8/wpMM9QgapKCvNSTfZSd5Dq0KKfIq3Mu5e29D0WLD2gP3/XjJQAhamg74wO
	 gfMvf8Wlc+qQCk+8yRMCPEuYcv/4ispSPLIPYAKk/W6D3vLt3OkZyOEsDPt+YGw4+aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oh3sCzFX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hC9S/ZYX";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E970606A324
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E970606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oh3sCzFX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hC9S/ZYX
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bMGl2230252
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:56:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	35Mj2Iljd9l9WyU63KGkY840ql0YrABroak2t9bFlWY=; b=Oh3sCzFXADBLGt8D
	y9ZjDRkMkPPBxKFSWag3NkfkHrdzCk4r0zGVQAawikdBpoTmTj+H7GtEEDseWL34
	10d9ycj+WCuT1GskS8dN2H3+Zsj6ct6rtocNYWDnUu6sQjpExldy05OrSboJ1smQ
	nl1f9r6IyA856JTDj9VF9sq4RBtslPJ97hcPoBbfWvCCHnBTyfgkKe59NO9ER3H1
	xkSZAYVb4BeZIB9uh9y8gMephSVHopPya4NiJ0YETuTsaOn17UfdrXDraK8Fu6kV
	ZC65iLgJ/u4tVLzWO7qvH/rTAomYdkXycZ3qtYLcbf4lYugWeHNaDdu5NTg22yNa
	OyOstw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e1xhg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:56:51 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e1b177df04so244320b3a.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479810; x=1798084610; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35Mj2Iljd9l9WyU63KGkY840ql0YrABroak2t9bFlWY=;
        b=hC9S/ZYXENrTnIRHuxP9ER9Qwl7QanDcVRZo/yNcWok2Krlplimj3mOe7qXykuzwL5
         NeEv+MMfxMR1bbHCGj4Wh+3QoXSoEEMNsmGTtTUdqMjGpovHOKl0yEhu6biPmWoUlpyk
         C8rsOBYrGxY1bXfRFMcXjSu0CEJx2pfnCbVn8pZ5m3zUEqrsheQwTL0n/y5AOi+QbcOK
         lzmamWKj8JydvRIKWwvAiTiYWO7o3dB4rvxLTCu3vUiwCnpxgoyp32NIiaDRok4Tyd++
         mk3wwAMHkingmeY3Jji+692xKz4ICA/zEgGU0DH2K5tqeS1kJ5p8M7X17e4MZdG4vFnh
         XbKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479810; x=1798084610;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35Mj2Iljd9l9WyU63KGkY840ql0YrABroak2t9bFlWY=;
        b=FZcjfhsC5I1TcM+opRH0PYn8e1AuYevxuQQAt8lpNidQizLcCHWeXoFBka/ISO4r7Q
         sbKFK/q9oaj2UcEzpr40MdZZ2UCbbCyL3vA7uYpjojRIpH8ema3RfTDllF4ArxR5OY5F
         +F0tW/XYDllFXsGT6oZvm1YCDUeC7cvskL1DUtqkBqMPOXLd8ttKpUBMlcLIxOCTefWa
         z6Jc3uu1HeQS35nkuL2wvfIT6lwXPnan6uwYDZW7IsNHgr+Hsn/lHluXiq4oZWfQ2OYM
         gT8DHxjWcpT8Cbw2J7U/YgceE9iuqeD5vv+ou1GA+zsaZVcN4eBNztWNao5wfqXwaqHl
         ME5Q==
X-Forwarded-Encrypted: i=1; AL+hErHOZfx96gPl7rHozlBY6d9mcZt7MQ3afFE066ir8Ps0zXBrijSPZ1ms9Ru4G0jrW2YDlNoeDF8Hg7Dk@vger.kernel.org
X-Gm-Message-State: AB4q+uE+WGZzDK2dNAjYN3/zSG1hJUhNZXl+yKN4eZEFihL++95iNxSh
	kgWKAP5r1oMKIomBUtDJGfFzJt7TxyecjuFqlEy24jSTVk+v2BtDLaEIhO6u2e2pjlG6Wi3Xk5b
	4baAJba+qd6+8UBSVF4RQ0TD6Fy/zz9K1fVKSHSnFdhVBikIUJcpAy9lxHS1oZbh8
X-Gm-Gg: AZFdTZfp7lszthhckw725FGYLYVdSFb98/abMT6yi8enaCpMZM/Pa2+qGTvbGsJejVA
	4faf5nYJR6dRq1ji8PjnR07xKWurBVnFCBKn0jdCSsqJW/7CJq3ls5GW6QePr9TjsQZMOby6jE3
	eMS+j//tRNNJwHDL2ddzxkRzpVE96Nh8PtmYWNW2cwzBXeO3Ntpy6i0SBa5wYt3tiRrRHxz/uUz
	EjYxLqmCKydQSajCWVYXoYgeZzCiHpnk7lkoK3N5yBXZCRwCPY/JehJvzyAv97hhhi5WUEJltWG
	ZCAFcxXXxMm/5O6mT7CvE0EXq/XCCts/LqFRgzFT3sBt1GGoW1pA0e0mAAbA/BkH4+uc14JjXSH
	DspU32O+j02DKFT92AECb+53jg1cjEAObD8tKwSSZ9JdsoqR7KSQNVfpRBUHKqKXsjPg7MwO0V3
	YlzGk9QxQw
X-Received: by 2002:a05:6a00:179b:b0:8e0:71f4:6162 with SMTP id d2e1a72fcca58-8f2112226e9mr366728b3a.53.1797479810286;
        Wed, 16 Dec 2026 19:56:50 -0800 (PST)
X-Received: by 2002:a05:6a00:179b:b0:8e0:71f4:6162 with SMTP id d2e1a72fcca58-8f2112226e9mr366710b3a.53.1797479809789;
        Wed, 16 Dec 2026 19:56:49 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:49 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:07 +0530
Subject: [PATCH 05/12] dt-bindings: clock: qcom: Add Seca graphics clock
 controller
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
Message-Id: <20261217-seca_clocks-v1-5-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b235d83 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=3nnXE3CYK_EmFK0bisoA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: uLpCBtnLDvvo2KKHz5VA5aS-vq8oBEm1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX5FgqrBJ3bNis
 lItcO35kT5X2GYNXGvmHB9BRcstY5mwACnbaKdqi/aAMkkSby45J+nA5XFuozb8EWjzBRAlPtZq
 SXuyhtaDM8Bt1jDp0abU1fa2hm9rszk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX6viP1URp4+Se
 QfXUulxq08TYUbfxz+uw99PtXmtMwtDCLrtmQr6wHaUrTNFup6TZtfpXszxEEFANUhZILY1Kx+l
 wo0OySW3gFBwrKnNi+L/DV8dvv149NB6Fe5kV7cVsZkgv08yyer8rhh7S7BXg/SHopIvJJ66RfV
 eyRXiRALMDG3GmiOZTpB0yzc+PEVugKUeGZnY4fcO9B8VLljoW88C4WBHpL6XmKpxBdG1nZQzJL
 uTcFJ7jxpyhrHE+Qx0/2TEit7k8xfxsFV/c5v3hupngXtA3ec9rRR+FrYB4FZJl1GDnoDTmGXaz
 +ETFr9sXZzZOoCuGEJEn+KVWBI6oVctvmCIP1adW9aoQXZDnd2EH0wluAGVhjXKP8RW8HU7tEvD
 87hjMOVRyC04WF8RQMHFocD+zvFnEin90Jjb0gjTlTCdXAQnjehPFNOrYPvP/feGqBPEPVqOSXB
 QUf/0uEFbYxU11KsKeg==
X-Proofpoint-ORIG-GUID: uLpCBtnLDvvo2KKHz5VA5aS-vq8oBEm1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Add the compatible for the graphics clock controller found on the
Qualcomm Seca SoC. Seca shares the clock topology of the Glymur
graphics clock controller and reuses its clock-ID bindings, differing
only in the PLL type and the RCG frequency plans, so document it under
the shared Qualcomm graphics clock controller binding.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml
index e62e6127b06f6b9ce947e9ca08ecdf2acba17db3..7a367fd69769cb329a77b0932c4bc2c06f3e57b0 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8450-gpucc.yaml
@@ -41,6 +41,7 @@ properties:
       - qcom,nord-gpu2cc
       - qcom,nord-gpucc
       - qcom,sar2130p-gpucc
+      - qcom,seca-gpucc
       - qcom,sm4450-gpucc
       - qcom,sm8450-gpucc
       - qcom,sm8475-gpucc

-- 
2.34.1

