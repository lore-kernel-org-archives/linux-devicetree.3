Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347956;
	b=4d+MymQEOARl+8S37Sqjo4uWUH2nokTla9e7yRUsmw3lTvUJQKmVFRs3Gx/99VLtKbRu
	 FK4Y3IT1zJHY3f7DGIAryy2k0lF+07N+sjiTyd1dnlmsb/kqHQNaoTUuagvfAzTqaCENt
	 BqIvzlSOHv06xtQZ+EnugaszkGQeBRNx0FXkf9rxhb1HUbg+BkMiIWx7N6eiL2VpoEeDG
	 Uh0AvMlYgldbYNn9BgCBsXsn3V91gvTuyBM0zJm4JG4h14zqJmQm4WQTcipG+ETLfAMo5
	 aKo9x7YjRLTUwBkI7tzTHrVu4zcPw7gfUAq9hIwQgSUAMX5JuZ9o8sr6A2pvAoARguw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EMaFL+8x8Y8L7HcS0EU2ysAcppIM8yP/N1EepcMRXvQ=;
	b=UTDeKTkQmhhW+hlyT2UBU/dMA0W3Ha0nz7TGAyBOBmtAmaiswVkHb8Wyyu0vpJIhAjuW
	 Mala9bIQGCF7JnS/ZaAWCNDPHmLzCRv4c826CrENLLTXc1c7FXcOd7rlDnmboRq710XNe
	 H9uN36G07r3g2K6SdbyOuqobjJ+W/u51ngsM/tmXVZ/bFkba3Sabr7KbD3+HVqk3Q+BC3
	 kjwsDA2xTITjE8274m9P9tbSwga/sgQ99vICGDmjbR1Soy1cINJU1ZpZXq9bFFzN2dPKf
	 eHJb4rPq8LYefuSvTpt/I57RKMdW2BUOlinA4aKLWX/8OGq8CQpOAJAYdLLco9etLdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hp0JQvOp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZbFdSE7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312CD606A336
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 312CD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hp0JQvOp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZbFdSE7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFE3hj42187554
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:19:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=EMaFL+8x8Y8L7HcS0EU2ys
	AcppIM8yP/N1EepcMRXvQ=; b=Hp0JQvOp19odrSO4rutKA5TjozH2vKUceR/OpM
	E4ETyHgnYtMI0qOojGndmL6fFiDNnQiAtOvSqwu2ULpET1oH8qjalzp58dFTLtG0
	W8du0ZvAapRruuygMAQTZf/4T9PSyCYJ2uzuZStB3T52Wh/B5IsqFrG/CygZHxZB
	PQJZNUO6OBlJdJAyn1e9ul4TFPZpRvR3qarVrMxYlE7Eq/NLm+otKexxsXnA4ygI
	QehwXSWTCQf696KSW2RIYxg3u62a/dXw0SxYftuF2C0DSgGWnlkqg7NpFmvdXk7b
	x5TtHGc3AquGEvP66Ifk3J+7/XI2aN2XwLqYQV6cD6ilvgBA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy8b2h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:19:13 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f01d5f4d19so348366e0c.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347953; x=1797952753; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EMaFL+8x8Y8L7HcS0EU2ysAcppIM8yP/N1EepcMRXvQ=;
        b=dZbFdSE7mcj4uAnYIKmV52BGnKYMHHAbB/CiZW/aBNH4hQXsZp0P0fQfBFp3gN+Gh+
         BbLuQfDd5WusbA3Km01DUbg++kjFCMAdQ7uAUBJHqgqp4grM/NWIdizZyvdIqbJdvr5T
         n5r4TPfwOTkgmWHq0Jnq5RrLiNzf6LgsmVSXI9mmsqm+r3OS53jnFREZKgLrUh/sGnN7
         IS9R6iG5//1ZTY9uM8SawpLXmVSQwhMLNduKvaIMcAbbVhpR+3DZX6ZodL1ya0RyEaNq
         9J1fjJsKc6qAMYFIcGdJ7vJ7ABw+s2ekzFpVSKAmW7STWR1EflRItQaw3WdRlmRRO9ca
         A8Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347953; x=1797952753;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EMaFL+8x8Y8L7HcS0EU2ysAcppIM8yP/N1EepcMRXvQ=;
        b=dJELfW3EM4jDjWOqN7iNDelCfu4SjXjOG61qzBedefmqW5o8ITb8lnEMw2HbwxpvGk
         jX56ArMeRkzNL+cDX5oLQaawdKmGh80QvQ/0zW9BShfvzxf9LqyygYxS0uAJyV6XJ9er
         jkK4OZholcXtbeIvJoIJ/jkLjbLLO0oPpQOGhFq8CqXyvut2MQVlntHL/5k0QjmI5QYJ
         j5RqpjefpY75bRWY7QTPjlsgaBLDDHYbMtxgWpTJAnvEYb/RWZPlRgv9F1/0NGs39Bh5
         BmLYWXmrJDRlSUa+AOzxI7Dcyf++CBRQDOZsVNYk6r7VeHQS4QV0j8W9r4riTsc9YS4p
         N+hg==
X-Forwarded-Encrypted: i=1; AL+hErFwbzxtT96bIh+8SNd0RQOsmjlDD6MzbKQSmsUjak27aYfuJoZfXpDaJhv1671kRkvvatvSVu4xtpVv@vger.kernel.org
X-Gm-Message-State: AB4q+uHARnxAhM7O1tIIWnBnPqgGbM0c/HPF/5dZqS5MQazcO8oxTsLB
	MFE4dG/LoKc04X0aDQCjO+zIIk8OfY8vEHn4IB7l3/XJFt60u+8mh5pW30146WHJZWgWkmglRNZ
	+aiWxv5Q2mm+QDMjS23XYjTXbNgKhAywlq//sQ71f47ScC9fJcZciEDreX4Dl8GNG
X-Gm-Gg: AZFdTZfOeoPxFQeHSoW6vXZ7SqfIqBesShjOzEsxQrh3Al4n91dFJ9klqQwIYP8CkFC
	nG2om0Yrvs1xQfR+XJNcV7yjI+aGITpg2xoVx8eKtvzH0kzhqgq0o3c+pYXeiedte0Qt/dE4QGB
	h9Hr4yDvEnLkOaNUHAMJmRNICdwkndUu/r8TVCCIYS7Pmf3+p/vLD/Y5u/KeFEuU7DpXtHudBp9
	rcEbwCpgRDA9avOeh9EUCLriv+Wao6lqdTUpqB6scJ4x66RKq0K4m7ATYXVgk5ztMfgbgeNGhc5
	WARBUQXFP+c7f+KxkC7h58YQSt9KhaDF/uUzzpVm4tqFV+DjGvwEnKzgRHsNGg775Ruy/1aIpsK
	DavkWdvhW+m4qtpukVflT6t0lYD/BYKrFVC1/g+Id8nVSzeRl9nAhYuydQSjoaNtwEg/giJkd06
	UrWBhpheRjEq9d/VG7w0cFSHGAnCZU8iqvIhJc5IXb7gIWmxKauOADVYpo5ceiIxA8sfYyiJ5Pb
	Q==
X-Received: by 2002:a05:6122:ca8:b0:5ea:94cd:c5d7 with SMTP id 71dfb90a1353d-5f1a17ecaafmr1067867e0c.16.1797347953358;
        Tue, 15 Dec 2026 07:19:13 -0800 (PST)
X-Received: by 2002:a05:6122:ca8:b0:5ea:94cd:c5d7 with SMTP id 71dfb90a1353d-5f1a17ecaafmr1067823e0c.16.1797347952884;
        Tue, 15 Dec 2026 07:19:12 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f59f5sm4059632f8f.29.2026.12.15.07.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:19:12 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:19:10 +0100
Subject: [PATCH] dt-bindings: soc: qcom: eud: document the Seca EUD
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
Message-Id: <20261215-seca-eud-v1-1-d8ba3e2eaab3@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAG1aIWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3eLU5ETd1NIUXdMkE/MUAzMLw2RjCyWg8oKi1LTMCrBR0bG1tQA
 SZkgbWgAAAA==
X-Change-ID: 20261215-seca-eud-5b47d0681c38
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=986;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=J9QDIN0M4T4pMHJRi+axzsYBvDl/YMK6CpdVQl6b89g=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIVpvqqJPjRBZ8dY2qU/2Rj0cBeBk7ujgWyRSY
 7Re+P5PkiGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayFabwAKCRAFnS7L/zaE
 w6YAD/0YWZeojPZ538BFrDfo3KagXGbuGQ3n2kVIOuNsv3TQp773p+BJmIZK584qPDAAfyJVlhJ
 F/ffGNogZR2BXgG0ARAfVERIRhMLjD+gwe3x6vnG8ZlEeP0tvtckzBsqORc0UaIjfTJWtH2Xw09
 zfCM7KiIB7Xczfy9WN8XvJip9V8PyeHEY8+9LzZ7DT1zrui2FsQcZJzjFspTuoX5pWs5pvsBi01
 5h7v8RF4UOJasmMJOjkr1yo2phJnemb0TPT1X667VCt6XwRw4fNHTUCSbIXoPip4x1UqhyZ1Du4
 y081THLNDnW3MRHWYufjJNS5AU80/ANtzkF5un21RHHRW0KsZEufgBBegGlSlkC06iVcvB/V3kN
 auuO6poIvZNuKgNgc2SqzbIUCnaPX2G9ay7O74MD5J4XfKdfi5wm+8syp0t/DVqIEtYy/qP/0iC
 uzr8WlggkPS7gf5jhgyaU8nAiR4B0Jr9ASoT6v5H1FMpNp9f8z3RjahtbJqnnI6cglJMTCFZJ7l
 +NIccw4qRC9p9AJJ/1O8Fn7ePq1gqfXgocZQVrKVt5Hu0KqU3cdN7hI/aW3BXb2fb9z6fpOaxag
 Cldc5+i0xK2LBxl55pX1x1SAm63/bUgm8LBBSYTBad+f5kIW3S4HuD05CP5K2OAudtX5WTSeq/D
 KO7HyspgLUTc5Xw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b215a72 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Iu6wWoCuwVOxVdQfr9MA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: ThgxeGp_1llbhIOxa59PlebOF_OtfIVg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXwqa9d6sc+Vmi
 fVmXSi+k9RdGonVogLc2g5AQLpCf1m52qrK24SiVAyWZdqNfhy+hIfXjY9XLYV3qGG41NAXgDIL
 kP+ix23MSyGn9mRIW72HSJ6WB55gTCB6gZ2mrctQoXj7ClGZM20Eb3Bw6YV9AgwpjC+7/XkrJkC
 YjGUmQsrXPUmUP3vT3Dgj5GqzCSMpLc+NqVLArUlqY4DKQL2qtK4XBTIH6+Xg2jfQAntyLS3SDf
 YDRZILXdsjElnKARlDNX1xCxamoOA6b7aAJUEU69MKX/ZuvCSBfRYJ6lXQdLTl9rvFoC3t8wa5X
 SchA6sUlmqJJo/aWI754FyZqZgUpH3Cq6VmHJsp0znQGREw21+J0h9Mw9cfpCP3X2Ilqt92OKn3
 1JbAsFEiBiX9oyUZkjRe3jas+qfPTHzWhpruC8fEZV6NnI0APe1LoK8VhHzwd9MQepfPfMcbQ8e
 8TVzZzluCqjOF/sYUPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX/KVpSJne6oSU
 Ag5jyK+w9PClr8AAPZYnNp8hBU33G8tJzydDIv5QeRiR5y+IvY2eOmjxclVtNcmeyd4/A7EB6cM
 Fx5fJtZuIOG3UY31ODWus6baRXJHsj0=
X-Proofpoint-GUID: ThgxeGp_1llbhIOxa59PlebOF_OtfIVg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

Document the Embedded USB Debugger on the Qualcomm Seca platform.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
index 03de2a542478c706dcf4b1bb7632f66579b1ca55..721f7ff2a77989e579f5f5353edce3c717ab5edf 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
@@ -19,6 +19,7 @@ properties:
       - enum:
           - qcom,qcm2290-eud
           - qcom,sc7280-eud
+          - qcom,seca-eud
           - qcom,sm8350-eud
       - const: qcom,eud
 

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-seca-eud-5b47d0681c38

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

