Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140094;
	b=FgHOXg1hFvrPBSFd17FdhBwKp/2Tmjdg+vareznR0uK4R+uOMefjFR3FEDj1tw4WeGRO
	 NAvyk+jOT13CB06gTTbu6BlpOLDvh9r1ofsiyP2cdQUF5Vv6D0BLyVmAXts2fdfPCCi4Q
	 c+unn1ZQyMttrEKG2xjE/LV2lAuahLXkPfOCU6p+Mxz4Ua/nVXMLCT9V1Qv3HulYmQrSY
	 58boFrZTHrHsikMM2qWjnFTFqX5vu2AdiTsYxx98TpiFCjZIGS7Qt0hGUUMSoSr3NGJMQ
	 yFCpdxgI57bKIQ0/ADq+Uz4Tq96sGlKH8KcqzBs+lfUNB6VzsLpiA2gRE92OzXa4r1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=muHDgdbbUJm8CuQe92hXIYgJE03C+dTL+SaibHjpf9s=;
	b=eNOj+hjvsiWKNjLs5+/i2NpanENLs2gHcBxgN+VhFrO7L2Nh+lijwwut7FB7+p83RHqv
	 +RDjR8AyqIbF1iZb3GOoA9tHsndpot0sW/f+aLeD8v0ZimOkoU5/DcNaxAp7/Txe5EPGA
	 cXdJ4A7XbvUyOArGEZ9NYx5s8GzdqcBNZaj/r1TC4zXFtHkQ9xWSrsWan03UoErz4RzGb
	 yncZo69+uKmNz7b45KVmKf81KqW0PMCM7X0Rkl+8zOn8kJvDOVDbhkE97ZWBxbv6POB/x
	 bo8UCEiCqz/yV+VwLP219chG05Bup4NurFDvnT27atvi2KidlbtSiH5vHNiiI0cc9dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W1GZrEnE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wb513IUx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA79606A331
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA79606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W1GZrEnE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wb513IUx
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6lTS1996731
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:48:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	muHDgdbbUJm8CuQe92hXIYgJE03C+dTL+SaibHjpf9s=; b=W1GZrEnEXkJc4P4x
	581aZkFFappzC4njEaTQSbJWjUpEtgukB6LKUQk7qDaLDNGalBIBGo38pFiCYWq/
	9BWBuU1EsmQ+bfXP4T9CtU/OYNgJcw9Cx8XNVw8PwTNMNyLFve/B9bQNmw8GSYeV
	+OY20qRFY3K+LfOtXG36n7Rmtx0JUp0sinNa/Rs9q6ixO5hHzW8sYSNEQX4GsfaP
	sxz/UYGTOpdVYlF45db4lMWvUX5DRrPRyZFuZSTXoLjci5+rjYkwcwvPe641yauS
	s+Rjy6unbTJl3pjSRapQaaDd1C1J4MFYrzG3X1TI9C+5FT3NNvjtFL43Dx83yX4f
	+PjGkw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm2je-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:48:12 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2c0e6653so1011782185a.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140092; x=1796744892; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=muHDgdbbUJm8CuQe92hXIYgJE03C+dTL+SaibHjpf9s=;
        b=Wb513IUxRTvdSwi9qr2BGePNwPIRapZ3vDmW4Jfge6RWGj06RMwlkrx4KPRKvl3VpF
         eMqxngfH30xFxsbC6wtei8dfuMtLfn63qLKfV82uSL2N44TtF8FrtaXUdkprGq8/4dPH
         GplQ4MW1zZ2fshUlEPheHAmAVrqSuZvFVQN/Nli3h5snt+9x3EkDgcaxq+/H5Q36wQAi
         Yraer7ztkfw5+U5fE6O1BZvec1wCvO0YEGsuPvVAnej0n411WuLd5pznWdFEkn9aMJpH
         LYUZAQLm31A6ohjetxTktQ9CZWk//vewFf0xYrL9R7qczZXLuW1qeZV6MleHnlV+QIXf
         1VoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140092; x=1796744892;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=muHDgdbbUJm8CuQe92hXIYgJE03C+dTL+SaibHjpf9s=;
        b=hdhdNzlNbzYcNZhEOAVYpLF3L59qTp0lCYbWzRF0D+5DQkDUNjmkse2DCMI42PqFqQ
         W7a4CJ27wPn1VhkEcHh9A1mkZAmj8DRBM3emSeIER8VZMdz0XZiBmNwMAS+zG9cmUeue
         IFSJMslNv5CcZw54YEIuPuLno8yYsYXyyW4xtQFk3+8xP2tR0/bRspi4EESb5h6cVwof
         BuO0y0pPTuY1iQId6uRfdZ9HUv7SVx07b5Bu7PLaWVFWvXRaACDNJ2Jov/z9Iw16/c+i
         xYX/QZjFgQzKjk+wIkyQYi7J574I9ITvihY3jM/EqC0z8lykQGUNRo0L5PHaW5RGxNHS
         ATyg==
X-Forwarded-Encrypted: i=1; AL+hErFVqYVDBmAzHhaWe1SONPJ4BLHLpkMvhd6Co2UhhSR8qxB3eySqzxH+Sk0PErLUYfrI/oJQuEJ4l/y1@vger.kernel.org
X-Gm-Message-State: APuU4Z96rR2/FQl8pzSthVPHpywsm4sVzLK+Os+GF+jVVdhgz5k2gEgS
	TU3ReM6xcZ0IpfFi/yusMmQ9zublsaLb9GPpIS6AWSMmxfI0FJUhrS5CPrk9am8ksURfWTEL+KL
	906ghXDVUqkpiCsabdR+qE3PHLqMX3oog2KUffUWT16YqB/vXv+qJ0wY8DB0yTFGs
X-Gm-Gg: AZFdTZdh+2uXd9qZGAaNwOlUqSGCC1Pa9qLyWyFO3oryAnxQJOOsQwvqx3c4vN91R8G
	Ws7MgAxc6EGnn3BMsIPNAfuXmfuUhgI3f1lPpxO32b+eU4qPk4CPyx1+CHZFXz4oiV2mvuXf05R
	xpw//OlkiZaXind7cpDtw0xyBe7zApLN7rFDmMcohw23l835X2nNL4lWhvqjJFlgKglHLTQqAUc
	0pX3dBwu3fItZCkO5hdTyC2tWPb2LIHpCanpYfbe/sCatKVEUPEJQeEY2VxKBecyvH9A8E6zQAp
	U6yKUWZb/Lug3ZvxxF/eAmFEi/gKOvdIsi07ruHS0S4xlKNvp5nAPaJU0zCkKJdBHR4jZMa5ST5
	pjICs9ninS2Q7sPv3XgaJ8rKSfHXg0QTBr0tYELh69El3qavr7zCvBxQFTB9Zsj6SdxSEUsuiRQ
	hwxSW+31bDVc0JT1fI5oVAxdBwR7z7gRoARBY9sWMxvdrlLpQZE+OaOwbGacorns4=
X-Received: by 2002:a05:620a:a99b:20b0:94a:e52:b566 with SMTP id af79cd13be357-94a0e52b840mr2839617985a.28.1796140091447;
        Tue, 01 Dec 2026 07:48:11 -0800 (PST)
X-Received: by 2002:a05:620a:a99b:20b0:94a:e52:b566 with SMTP id af79cd13be357-94a0e52b840mr2839613585a.28.1796140091013;
        Tue, 01 Dec 2026 07:48:11 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:48:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:47:57 +0100
Subject: [PATCH 7/7] dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an
 off-by-one bug in GPIO count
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
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-7-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1927;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=x1ZRjUigM7oqb0gFhmhLkQmhEH6t/v7ZmE360a/qUpI=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwqTABnkoJalaOpSnD02RehAL+dDJEIbKVzc
 bcJrcC+lvWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKgAKCRAFnS7L/zaE
 w9xEEACPi3ZC5KCRZqdOplbFZ0roq7UDvZUqfe8D4JIyOZmeN42GoLOVxULfZwAb8I5aHy7oc8Q
 ZZEALfbvT5V7BLMfg91KDwC6E36/QzMldQuSiOLVipK8tP4lKiL/HI9O+A2k6mjM5Re7G2bmtRn
 A6Ij132TqqekQUpU3uLnU1mRL7hs9qcim/XhHoXLxbOcP/G03ZqYQir8gyiozU5Pt3cUtn7uORf
 RURlrtffbfFwjASmRBYraNGmw0y4cxmUqWZ28M8F5uDBdG2W1kb4ZcGtCJ5/sQJONYJNa2cz1sr
 YJjdmTVuHj2inJKXfYrgO1pGtL+slukSWc4smYCkuZ8TNY1Ssfd6g6LBsXlqJHk08rR5oQJ9XS0
 xCJFyg+91r/Om1b4kFqQMkxw9GCrFiWWMJQ4iVx361tDPvJYYHETyqRJUMoeG0bPHNhuGH7y6C0
 awIEGND5cq6Us+biRyxP42gUb7osxnauo6gQp+LzlG7soFAtYMuexoygqyk+QfoncD1i7xeAaKf
 PIG9mWrWV51ck315v2stxi7lDAJmrK92NYrNpUavYVCP/FFQxVSaF33nsdGFduDkZ36JnO+Qbkm
 +7RE55BhfrbiEZWot9kw5sUAk5F5fnBHTqPkD1FJFEcyQGZQzHo7csL9gQ2T927x02UA2iCJTT2
 0Ob0JRCaYIAYkOA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0eec3c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=fOPHXiKvEl2O3HGZSIQA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX86EKLd9x+EFz
 YOuETI4Jqw4n/2lFmvC79tJn7IATGKFr4ISSlpj9SJlRyqnC3qKVqVW1XTpHy8MI/1Ez5eZyEPF
 8PAQ9CgYbaP/M7S1INcr74ckWQpj1VY=
X-Proofpoint-GUID: _dcLmKQakZXSZSOLaW9yYQihLyiRXupl
X-Proofpoint-ORIG-GUID: _dcLmKQakZXSZSOLaW9yYQihLyiRXupl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX/7H4ia1KwqEP
 eR7ILPNQeyt5QpwbutOnPlNjJCrKQusJIiMYJJY8G7l4tEM292zMeeU5yz/fxeEBbgJ34ls0FVE
 YAo6nsLoTaMKG+oDvEI7gAxqaq6qPp18vR9Z9GCrEG7wyXGN1V0xBQ39dG/aD7fly8hJxyHbY2D
 c6vV+Ye3j0LfAdRchaJlP66gEAapkcFNUslvWc2JQli1NXR1nDFAfl0DW6HhnCqSAjHwqf511Jd
 ZgrgGutcgLxncOK+xs+gIjr4cfHfFdiR77hw6eiNGCqks7re9+DxId5jWjLtdhMBczA8L24Z5zj
 tmm+w1s+5XYjML19fG7rlMsUODqRLhvDwVtspXNv4BeLvBzh5xkOgWjuj7flXaTuFN8czCQsyfE
 BRnsgB4Ulr7SpfABEpRTZ8Mxt4+gwrOfz/okXrE1w3xLKP3kEuOCj7zQK+X6a/7jcgV2ONDqNys
 dh5ni7r3n5Ej8nAAYKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010062

The SA8775P TLMM has 149 GPIOs (0 to 148) but the binding limits
gpio-line-names to 148 entries and gpio-reserved-ranges to 74, the pins
pattern stops at gpio147 and the example uses a 148-pin gpio-ranges
which doesn't cover the UFS_RESET line exposed by the driver.

Update the limits to 149 GPIOs, allow gpio148 in the pins pattern and
extend the example gpio-ranges to 150 lines.

Fixes: 9a2aaee23c79 ("dt-bindings: pinctrl: describe sa8775p-tlmm")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml
index 1100ddab52290093af87250e4181043e924497a5..7e53f389a6993a35cae7b39c2583c0f2737ff584 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml
@@ -33,10 +33,10 @@ properties:
 
   gpio-reserved-ranges:
     minItems: 1
-    maxItems: 74
+    maxItems: 75
 
   gpio-line-names:
-    maxItems: 148
+    maxItems: 149
 
 patternProperties:
   "-state$":
@@ -63,7 +63,7 @@ $defs:
           subnode.
         items:
           oneOf:
-            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-3][0-9]|14[0-7])$"
+            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-3][0-9]|14[0-8])$"
             - enum: [ sdc1_clk, sdc1_cmd, sdc1_data, sdc1_rclk, ufs_reset ]
         minItems: 1
         maxItems: 16
@@ -122,7 +122,7 @@ examples:
         #gpio-cells = <2>;
         interrupt-controller;
         #interrupt-cells = <2>;
-        gpio-ranges = <&tlmm 0 0 148>;
+        gpio-ranges = <&tlmm 0 0 150>;
 
         qup-uart10-state {
             pins = "gpio46", "gpio47";

-- 
2.47.3

