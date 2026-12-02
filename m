Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210900;
	b=v/wTO51qZB3fU6iE2FMqUvw0ZAMO0jz7G+7/7fi07SJkWTeWsDVNVWREs9zpMO7gM4hm
	 6iB+hjpbSfz9GK1C4qM5n2FQ4pfk8iTFm3/gh5qbn39KDilc6xAu7OOJfcGgoG5FaZNSp
	 vfo/MwEC+Tp/RXt0hGaEKSyNhHf2LaSxbM1tdXoA4fCcHOigF65gw/HOZQQMvoRwzqGNz
	 dqdQCuQkCW+Gd+EzEMBTSefAv9GcNj1Kdbpjse8TS9N1jMhI+J5MbGTwL6hrD+0vWtGH7
	 Qq7dlGji0i0DWNXTz5xwI2mEMJu7aaFzi72s81psXT/4QRgEOYKXfeBc1W7I6W39xzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CCMUkDiF1luyAoMu+l+v7JjDTv08FCtvm2u6R2KyS4A=;
	b=DYMIdB804M+rzVD5qVvCCvIEehTrE+TYm42vNA3M124CGQ1Kqvz5xyRZarwZyuN/DA9K
	 DB5+LPoNhs0fU1KthavwYuQ2S9q/cRXARgUg6kkLXT4qftpZfzv7YIy2jVrqcLDtq3KXy
	 i35d0E6p65YXZxUDdGxUpOBLun4L4T5caLXpydapCM1xl40Mp8XPvVGr0ZVWalBRCYdo7
	 a53AJ+0oJ+u0hU7/G4aNjEIyCvMRNpcdI2r5+VU7IWgBhskhhNZUTY6DZ7GAGIRGyR3qx
	 0hfT9NBkuxxa3eRrePrqGQcwpHR5JAAJODyS9+DtNBl5X73q3AImkOAjKVF1StYZfPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C4nOi+xj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i+cKatf+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877EF606A6B0
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 877EF606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C4nOi+xj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i+cKatf+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p55D2201528
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 11:28:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CCMUkDiF1luyAoMu+l+v7JjDTv08FCtvm2u6R2KyS4A=; b=C4nOi+xjXsA6NqUX
	kRReAoEOysz3vTAEfPP5ZyiDPw1GsT32+/SPHsZsJCx96fSJ0GhpAUQW/4wdbLo2
	BJrDD8xvUvp65mECHxgrUMQNYkwS/IA4Xz6bk4aJOGLnYTMc7WHJcxf3kJz1vpS0
	D2tdbAUE/EvmBbqPEPPk1ZvWqbQIiuYukmxU+rZ/8EexAY0janpWxKnGeQOBRZg2
	0/yvTZGsYdiDWjok4wx+mG3yjEK2hMIxUwu2dalqHzD7zksmJ6mhsG++tN0CK/eb
	frDAtK+cGXpbS7Rv+fBRfrR6kSR+RFl8qGMbtiJwNTh5gGpEAEZfWEiOj2Di7Vo+
	Wu1o3Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3jk1c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:28:18 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2373e9b4so1527674485a.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210898; x=1796815698; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CCMUkDiF1luyAoMu+l+v7JjDTv08FCtvm2u6R2KyS4A=;
        b=i+cKatf+ZEaCe0isqamv2MsxB+vdIRtOxoyGcw47mDBv1vMkxAKGH0hlw5Btr/3xUJ
         IS0pcpbAxNsNTx0C/S9O+LN8FMs7rDjrMqgqWbUo31q21bYnJELx4OlHrgT9r0n1AK4r
         P3WIJNTVKXxx8sU4ad2xpuol4t5UXdCgmwpuJ9fadCotwNO7wHP0og+Wpa4kEsq11Dxc
         6qrwZVtBvka0mEvsqJ7GTk8E9OlIfq+yOcjumemVib8xKfvUNKhZm+TmAkZifwXhloc3
         MRwTOzhqcqIbjP0cmFIot0t1cqf1vrnBPlNcrVCpq2lCJAKsmpSDNeBG7VPoTcvL4ndV
         FlCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210898; x=1796815698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CCMUkDiF1luyAoMu+l+v7JjDTv08FCtvm2u6R2KyS4A=;
        b=YRgidp7hIf2aezU4pyp6ac7xBgMuVPd2kfzhqR2jZPZvV4nBOr2pZUWCdpFZT2wo14
         l7zzMoZ/gbiDmibdLJjhfQm/nUi9lZBlxxbAmFgTQPW7x0YYGk0M9l9oRII2FA+Y1seg
         hYVrWf+OMS5MMJEVr0QUzxWLW2e7hd3Z4Td16aoj8hr+wy39UeFXslD5Usn23+84/Efs
         0LclWl/FvqGxYTP2TrVTjs03fWHtAb7CYBkcWHH6BAXbk/XUq82tRDz1yw9yTPgqPHM3
         gru7RfQ2VJnxY1iNmG3u2zzWa5M8h0IJMca1bDQ37T0o41mQWprPdWUEirUXFgsDXDG9
         QeZw==
X-Forwarded-Encrypted: i=1; AL+hErFnCJXYQ7kKD7XkOuztcB7UXFN0vEz/UtC2vqdpE1YNH+4vPYI4eP+RYmcTi879TxDcwuOngseTLBX1@vger.kernel.org
X-Gm-Message-State: APuU4Z+piaKxJH/pGDHB6HhDliVjwGxGIZykL8VLWiAvrSPXw2S2/z3m
	E3uBAkpZf+8mCq7Lh9Lf+GiBKkvzhjmMvjVFhFZnwLUmnCJqmM/QyIrsTQvRu9yJmoIAERt4l+g
	YQdHojPOZUSGTWtunCZhoocHKtWx9dxq/3s4tQDQSDO607cTiyPcDH8Z2LVjOySYi
X-Gm-Gg: AZFdTZdxYntRYRP+KI9r2QjLplj2r0Njg84qrzWZouq1guqHNdLA/lrFKTw6N/E/Ug9
	ikSm/tbVIWpkOG7oHny5Ii9/u2JIHJeqrZvPrB5GDMYk7fhrvjuj6VMADxK/tUH4Svl+eSCpY5W
	I/0Rtn+pv2raUm6TrwtqSfX9KCPcv2Yqcp4S2/ByNUzQjSui1u9Uigy7I1aCwk8gR03a/qhZO9s
	iKT3r0jXnL9qb5QiIxEew3eMOR4c5WBM26KzjPzFf970L+u7qlcQBCb/J573utXlrA98VMjsBI9
	+TtKgKmna8BPDSnDM7tj51tx5zdcehFjb40I8uBFZgDFpmkU1de57ip/iuvTcUxnivUEVVZOxne
	CEYb2f5qFzC0svLl+oAfq0wfBHm4tHPKQz+quT2j0cLq/2RX/7AnX7SXAuNTBTSpWRN3uXuriLc
	30sEsynVR37jAY5oSaUpy0coZRzET4AVRc/zxz8HVYNQgaHpK+1srEbDmdsr9UzmM=
X-Received: by 2002:a05:620a:6f06:b0:939:2d77:d6a8 with SMTP id af79cd13be357-949ba9f5f36mr7249637385a.34.1796210897927;
        Wed, 02 Dec 2026 03:28:17 -0800 (PST)
X-Received: by 2002:a05:620a:6f06:b0:939:2d77:d6a8 with SMTP id af79cd13be357-949ba9f5f36mr7249632685a.34.1796210897456;
        Wed, 02 Dec 2026 03:28:17 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1110719355e9.8.2026.12.02.03.28.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:28:16 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 12:28:07 +0100
Subject: [PATCH v2 5/6] dt-bindings: clock: qcom,rpmhcc: document the RPMh
 clock controller on Seca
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
Message-Id: <20261202-seca-clocks-v2-5-31319fd8ccb7@oss.qualcomm.com>
References: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
In-Reply-To: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=968;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=kE+pwc6D+RJkrdO3f8xCxJWSzyc5nIrFEZXxuG2NiAo=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEADFiQjX+SwT4hvD9prG16Q2dDxQCcZjmNkEX
 tdGeP4W9d2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxAAxQAKCRAFnS7L/zaE
 w11HEACU1YNt4wjABJWbTjksRHgTOPd+EF6F4zfN74HvLGBdFXgRWRiys3ivT46nPmcgzxJfc86
 kojOdHCQe2waEwDKAMsmzhiknu+hF6yuv8Hi4IDWn0moO54tovDCTAp7tGAbJbqs9+iMrLTOCOS
 EB/7isaycIPuxjLqu8bfjP37/lZQRkB9hThUz0a3piB80pW1emFDbHASyE+h7vy9uoO0StRSDh1
 nj+lM6pQTAzaJBdrKLMw6H+xLXH799QOAe7L+AEZeRkEKIn0wqJwzAKEeNtIlqQItQ9ntcspKK/
 c0TO6nc7jhd9k/D+dytTJ7u5IdvIobdU4Da6+hYbAUHScXibkPfMjdVLzXx0sls/1lx7odUud0b
 pBtJCeT2NMtfAAlhICb5qqy0NR4zwGGk54cdihFnssO55y/acunYlTJrME+bhT6MlRZcAIHZRdC
 si0m7xq3dvze01nfQKjOb+ewf8suCTq7igORNJxFAWBm61awSuJXIUyOflhiewIgoHSTOtAPcCG
 i7iH3pSnDe/G47DuhB5bYOIPEsEL8q9Cpq+zk25IteZ+uqGh+hMGuz+UB7MTPUMsrhNWJtu/NGD
 9DdZvejEQO7FN0kxSuQ7o3s/mIPGprNHxG4qBZekVGBUqWDhHOrxcOYosrmMcXV9NOIdMi+tW61
 E/i2lhudYrMV4Ow==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b1000d2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=2pdyNXWkZcuE2R3gGgkA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 8sx3v5IbBEqI5IzLPvFTJywUmUZnMiMB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfXxXLkG3+cwhHG
 Cr4HXhBHXd4Bwf/bvUMHdEpDopeLDC3odRqMER7CGVhFRlLGvjO9EQrMPgQoqVVrR313gjTXPQH
 tJM5haJuQ1YhO2HoOofMm6EKyw7CFdc=
X-Proofpoint-ORIG-GUID: 8sx3v5IbBEqI5IzLPvFTJywUmUZnMiMB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfXwpUrM1XSKv9k
 dTPOux7IzyWXQ1yY+kgCkw87YtDqQMe9Qoo/slFGfiDZdhHyPeLslZrKR2ZRaDC8ozXBz0USdWy
 nF3UDblg8b7OrA81P092gBUa26E4i0bn+hYo5JmLE2zoLCSIHN6K7svw+eGS4ji6xaVH8EIZrvz
 d+w3tDTWYcmILmsj5KBAlDztMwIpmzTLuPhYrIn0KcXmMD280OW9djIlvjdZazpBOEvVSpxQS7P
 9qAOYQ7ncoT4U9KLPxjNUDWu5IXlzZ8KyZLMKu5L5UWTGEzoFTFp1rxbJ+ZM35HtQRYMnP2LLoG
 BISW7o+oOjA+8crkSzF5cBDdtP4R4gNRJKzpmIOyuZPTg6s2GXbz2Hk6fTJsRT7EJE8umQ2hQZG
 D/Dnq8Ql/7N0J4o4n0DvsbZv8WxaMJuPU4P+84xrQH83BM6k7w/LwtzKBy6ZS8i/6RhBbe5EYH2
 gjiEHSPzNclGj38+zIQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

Add the compatible for the RPMh clock controller on Qualcomm Seca SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml b/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml
index 5c9b653bc2aa59ea85582d5bfd9aef5c48ec6903..cfa78198b2c0cca85888303b25766b7b01e2c13e 100644
--- a/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml
@@ -38,6 +38,7 @@ properties:
           - qcom,sdx55-rpmh-clk
           - qcom,sdx65-rpmh-clk
           - qcom,sdx75-rpmh-clk
+          - qcom,seca-rpmh-clk
           - qcom,sm4450-rpmh-clk
           - qcom,sm6350-rpmh-clk
           - qcom,sm7250-rpmh-clk

-- 
2.47.3

