Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340674;
	b=JESXAIwNbzXP242jF3IQcRuGDXAlCZKoYM7AMP1+tOU/SSB8OtRJuyrJzOuk/nf7ciNH
	 2GAa8CplIgD9vWmxZfQFFGCMEkimZJimJPEWXx6Lz7Zi3/iiR3taijfq1yWCehD69gQGe
	 YXiW3hLFJlRJpXBgLUUDwIEk9nwtr/Zt9S+xSWjVArxeuQMLM0/uSc4UNPHjZWDLYTcVu
	 rq8HZmgiqeyyzwe2REgU8+IdfaXGN5ryytgnVi4vA2XgGM3RK/B60GVFpwmFICXltm+ue
	 +P5qbm8NAdNjtet7OQfY8w1bedGZ/kR4hOp7Nd641VdE6xd0kxm74YOOxaOpV85p7hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340674;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=;
	b=YQ0geeYksbQ+9Nqpn2sc8PeQ9C13ykr32n++RpHnQB04P+mobedNFmDpFTocl/9E24oa
	 Hieyc/2zMgN4V5pTmGTRZIXbtm2gJRMO+Oq7IULKSprAzt4mKtioQtgZtMvhtJ4XfE/jN
	 fm+mGHMCpmWnctWSRn5tH9o9en5kwyjrZqBGcD/12rBcCSBYuEYwUCryhtwdw03ttvyKS
	 wLcRdoXB8xkOBORHzHsihYuwBL4O6eT4OSJ40kxibm5/IEko0nJYuyKFNkgovffNCExo2
	 MEl1zwAzDbU2PU3o/kK2qzvz8WVqBPQeQBnCY0hKR8gurSX0cDa0KDmtNvAmPFIxXSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDzHbtk4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYk5ykuP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4B3606A326
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4B3606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDzHbtk4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYk5ykuP
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD24wY2573056
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:17:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=; b=NDzHbtk4mJBV0H6y
	DzoeaKBSHiQGypUZMBqc0k6l1YphzFRcXS6fmaWyUoOyeJBs0av7feID7TcmiJVD
	xZI+S1cL+kp+rjo9ATNtZwxFtrw9kAPGpTI+XAErGAgZx3heS6zB6+j9twBM+zq1
	h/ASiJz4o4zNyhiqU4UV6DZBsVoFMICWU4LwuB6CKZhdXbASVeZJ9KRXvPb+JliD
	JsM9NMjpi1Bi6Hy/nipbRF1lg/4y/A6+ku8Dz5/0JxaWudrcFI82MRxK7KzOOKsN
	y9z/7/J75e1V3DYXIh2oPqFbXNbtLhwA1mFkE8U18l+mXemjZ0ypI1P2bYkvz0zJ
	2CT8Mg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy4238r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:17:53 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso460532c88.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797340673; x=1797945473; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=;
        b=gYk5ykuPZ2SaG9FNdTOp/YYei6LIM/cjVX1gyuG5BiJDFyGh3B9l9QJw67yYmces8Y
         hKktJQvpSg2dhlq3IhrNNKsmI6WRcVki+QUAxqP6W/UZ6yh+NmbEU5reOWCIfdXKy9o9
         7zEQTqXn6Oa4iUQg6eS2sQDAJ1HquKcT9oh5kSllr7+ztjcHY/+5ahE/WOl1JrddQHVM
         m1YFuImtr69FIDxXOYKI01JUMVm3/VMcjNO7BUaUHryX/tF9uEt/DI8fjPZn4rosF8Si
         sgdvaJ4P3BWOn0JTT3Q9/sT5HUK0LV/Xjz4r+H0m4p2Td4k39xlrr4LXRDszDaebzU0N
         tsLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340673; x=1797945473;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=;
        b=yCJ5YnXX1c2qBWjYxpHyA8cBp3LiYMi3ckqYN4JLkQ/0UonSqF2pi9U7L28BNHp5L4
         n6tc2dIkx0lVVg0n4lnHsRQIOtcy6T/70UkT2RmU/fOuEa/CVMK/f4AQgZSreAC5h9fc
         5uxChz+KUzuznz7PjUCputpQ6YZgGRsKMFIAciECMH+gKkOSxV5+YQG1cl+sqqH35FD2
         GXuc2ZWuJj/YTgO0B5/BL2/Q/cFDBpi71msf/SJjsWxbn0Z36QLiiIdHDcl48MH9m9Cz
         MepFBcYaHhjC2Rx7eCcoguf1XdI5e6p+z8bpluIOIDm9mZy8aYteqibX/93e8qx//OkB
         6EZw==
X-Forwarded-Encrypted: i=1; AL+hErH8nYmY987kuMwRZtjNAbpD10p/zdt7xZDLX1NfpTcUhW9vICJ3lN+rJq8eFc5D25V/mfebvY+qv3Ft@vger.kernel.org
X-Gm-Message-State: AB4q+uGrtTPfPu923exvInk0FrEwMwNphG+W1zQWzL70/gIXUpQtw0ub
	IrNG7VEW+CDfoPNo8TkGMY9QMo0XzKqUsn4qHnL+S5dQmrcdm1VP1HsOXHboE9K0q3c1F7Oqeep
	BzTitp4/xEz2TmJO7UrDOoUxk+fyYhIdZooNBlSNjf4VymXKFI9TCQGeoP1n9ZYHc
X-Gm-Gg: AZFdTZdG17VgBpA/0TnPV8PCXxL7DkRycZDJZIKrfFN+VuMMbf13qVtcYqjAgROAfOI
	smCC2TgoudujsEe+5qjevj445Vn/fW92XV7OGNe8WT4bYYDqU19Pbl96WPzyr90Vjw7nfI9Qjye
	ke71B/v442ceQevTS5MwtYQEKgqwDUilKao3j/xGwRYr8gEEiHIt2+kMmj/LHolnHfCQFjNcfms
	xdEhGsHRrU3x8NaRwbplKJdkE2Y7+iitgpLzwhtQcaomTqqg2IP2O017gv5CL5f6k3eBkHNP3P3
	BxW+c1oEDsJuqiyef+gSW/zqFafz3B7TzcAIk02DdUrzARCI8liqIW3c7g/o8wJb27YcOgg7csS
	oLahWsVnn5Lh+2vkrBMcJIkP9DdDOT3z3aNHnmD+CayHxulsFGi/vZbNPm1bFoh48IxTCzuf+H+
	gx3lYYnZEGFpEQLVd2I/PN61ZUfZeytfX6xjFo
X-Received: by 2002:a05:701b:220f:b0:1b7:89dd:56da with SMTP id a92af1059eb24-1b789dd5a88mr675031c88.24.1797340672867;
        Tue, 15 Dec 2026 05:17:52 -0800 (PST)
X-Received: by 2002:a05:701b:220f:b0:1b7:89dd:56da with SMTP id a92af1059eb24-1b789dd5a88mr674957c88.24.1797340672264;
        Tue, 15 Dec 2026 05:17:52 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm3821438c88.12.2026.12.15.05.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:17:51 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 05:17:48 -0800
Subject: [PATCH 1/2] dt-bindings: soc: qcom: eud: Add Glymur EUD compatible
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
Message-Id: <20261215-glymur-eud-support-v1-1-e451f2cf9d09@oss.qualcomm.com>
References: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
In-Reply-To: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340669; l=1269;
 i=gopikrishna.garmidi@oss.qualcomm.com; s=20260102;
 h=from:subject:message-id; bh=KVTdoZNQh1TXpeZ5F39PFuzK36okt8oVNP4yEZxaDiE=;
 b=Ep4jNTl7osJZ9v/m4NjQrIdEI1pdpv+74lD6ApcbuZIDOlupSsbqElDEBIMkSLWnGYauUL5Kv
 Ev8ZhQj5FmxBOunk/DFj3KxtmCL1oxriQKGTwPBlwFk6nPTL207K9Qq
X-Developer-Key: i=gopikrishna.garmidi@oss.qualcomm.com; a=ed25519;
 pk=TkSjNEhrfsj90i3wkABTZtAjLNr2cfYsujaTvyOIDsE=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b213e01 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=EDrkNSEAosLTjyyg7ucA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: G6HfPuAF8s09qUDuOHsTxrh4f4GfUzbk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MiBTYWx0ZWRfX2pbq5AOBXv31
 uDh6b6H8YfeQXD5ksREJZA4cwQMxhIJVt6SWjHcLjhjt8KrCOjrBEne2Sd/RTCvkBeKnEyn9W79
 4QdurbPrFp2muJpu99ZAc+rci1fn5lvlWKKAa3MHkwtUIYge8mz19sQDY5EN514bFMQ80ZDGwYi
 dMfAvwhRsNMHOOSO3eHt6HOvrlQV7bJCwcqpapqSqot2JsDChLJ0WI7cVhV+/43EZ4XcufWPHrX
 Q32uTdtSu73JX67IlnctTAXUwBnJV4+SvJO23lqx9/0XdfIo+OcRo+Hr/8SwoznqVQq/d9fO6vb
 WWYi4rNv1bqRCelCnBAmMVjkgcf5T3qHldbeJvq4w/OY8VcIP9lqEc75RTS4Utd1aDSWd4YF69y
 voQY2+scy6QnPk59x11zgDic6TNwx+8L8CSR2r6MtOBHmj4aZqklZ5n00RsrCb8Y/djW/hFYLL5
 LjCH/iLy2enGyMVaoSA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MiBTYWx0ZWRfX1lpsRJsbNrAX
 BhVYX4Xrj3Nm4ubvUAvA6YHSxSBmOgRpDRUtIKehuwWons6O0cLjSmI12gz71NL+JcrE9GuN51+
 LdWC2kX/FnwlslqUG2Mu1z2b37kVvbE=
X-Proofpoint-GUID: G6HfPuAF8s09qUDuOHsTxrh4f4GfUzbk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150052

Glymur has an Embedded USB Debugger connected to the primary USB high-speed
UTMI path. Add the qcom,glymur-eud compatible and require eud-path@0 for
Glymur.

Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
index 03de2a542478..81c6d5edf9fb 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
@@ -17,6 +17,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,glymur-eud
           - qcom,qcm2290-eud
           - qcom,sc7280-eud
           - qcom,sm8350-eud
@@ -112,6 +113,20 @@ required:
   - reg
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,glymur-eud
+    then:
+      required:
+        - eud-path@0
+        - '#address-cells'
+        - '#size-cells'
+      properties:
+        ports: false
+        eud-path@1: false
+
   - if:
       properties:
         compatible:

-- 
2.34.1

