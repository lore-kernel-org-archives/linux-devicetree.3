Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758204;
	b=KBcdpCbLvtY3H1wdcB7k3fMKsvzTaLgBbFsAkyy1hP3UKCoTfGwYHNkv6w7aJb2dg3U6
	 2Xf8r+GqjxoaIZv5xEhD1QKhX3DUdcTKTwaLTz0UlUBhN4hTlljEwm9UyK9qGB5bo9oMi
	 QCB3kjNfxVoI0TLeeklS+zVLueNr4UIvui/ATDT8iZKdgQr5erzvvgOht57YLKBvpLLF4
	 W710B7dGwQAvqoG3CjUTuzjAeTmWGii380YVaIOfV9ljQAZfNtBhnDd1/9TGbIBEjzaxG
	 h9KjD3Vig6KGxJiyLEZVs0Gx2ag/27wkp5TxftkfW+Gh6IEebElD++Gkn5Yt5rCHJfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758204;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=;
	b=MfNKiV4t1kq2YxkZCIt9wFOpdpGEMPhOd1i9NDKzNrwQ/eu9maAruifBEEKvR84JX62K
	 U3/l93ySxdmQz61ua4Mh3NDEv7qZYmKm+uQHJoK3dnFyrwXp/QONkgP3iBtpp/7mVXLE+
	 lwkqwRIJG3GslL+NO7ZOZpxqQN4zIeVAzXK0mH7+0Zs/tQqyHjoPytsfQs0c8+jXCmbYV
	 FLi9RG8m+4qJ/SEMOsPJpee4OunqgTemBUGfBcWLdiQeMwQHQNbpuXvkOitJud5P+1uRm
	 S8dgA7je5fwNoAUGXhF8Mf7AfOeMyK7jjKXnUPrzt30Dm6uK/dvSgAQKGrN54FOtyDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYADyrc7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="aIZtFIx/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CF3606A693
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 19:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29CF3606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYADyrc7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aIZtFIx/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqNQU3210547
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 19:30:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=; b=fYADyrc7KyhBpX2J
	amqGDIliUDs52Ge3yNLj2Iiuhf8jqPVROR+EcpcMfj1pXOAFmYU4ajBpZasTTFiR
	cF83gM3RD/UjA8uvCF8xlnbMOJt73J9TazBRFa/mtOJB4PiJrzsI0+g0T+8cTPoT
	VgC4nSNRhP1eppvYJ6oBML13uNxV0gMV5EFonQuV98n/4JPSG2EUBWy/qDqZL2nK
	R21mNF2TJv68eMofmoKjlK9CxEs/tZ6NMv1TOIMWQibcx5OXUeTg+jj4LY0zypGL
	GDNFyUcfSft2pgIOuOGIZov7NPPalL/GHEtjyVqt9yGh0CuEaD4AIiomAXfWXv9/
	sAKFMg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3etpnn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 19:30:02 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db1419baffso116227137.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758202; x=1797363002; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=;
        b=aIZtFIx/8VJ/zIEiaqlQuRlvP7n4T3T9YU3GQac09LacfueNgCEb/oWNLtaUf1DuRS
         zhXwIGWoo+OTQEdg6WNBbDfNbcjoiJsJRQYPdW6kqSF9v+RDAtsmN5LKvH2vBNou7OOx
         w3P/BVtz9rlhJN1ZA3orRbDIDKFiPUKl8FlZA5QYrt3KmrW9t3GvpseYgLpiwbF/QEOj
         v991NTLItGmI2rzUkGbTnHFmQ/lUd3J4uHkwfGWHDXhnbiUAxRGpPg8zRO109Jz6ygkC
         RyWQOkyf5ynQtujpm8l0i2uRF9FbKzjN7HjNlpjk6uVeGlP8jO5pu8hDSphcEhW+Fp/+
         MB2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758202; x=1797363002;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=;
        b=MeZQ6YLdqfs/IWka1rRlMgqIyWNjtNEy/h7P/FrsE86aIX9+s9b62+nmduB50qHk64
         H9ukFL3DXOyXgSGbuQ2UuxyQskKIjPqaAoCJSAhgmvel4+7D7CLQVpcptU2YFdvYl17P
         w7yESsbkCwhh3I59YKAyhGBsxoFPlWWBm8zwGWoNWi/9VcCvXpTz2Ww3u5hH3WM38V9p
         zAczWbjbYR/lKm02fU10sGRil3MISmx1B+oYnwP00iQ4N5/QoTpIVZ7DTauWC5Qh6ihX
         C3am0PfzGQALlragF8oCbdoOH0fSKhU2B0isJvaZrvrZzj/ZjY+bRvBaX6AfhNDJLQAN
         G2sA==
X-Gm-Message-State: AB4q+uGCXTfUOFZIJoePKLbGMr390MNZXz1U3NcCN7FMHgKW2ovRDf5T
	0PPqQnIz1mVILdUxe4nIcmsxUh0HmNYTODwIVr97SzJv2nxa9OBUACQYIPZy5JCaFc5c47DyKak
	GU/b1KS/NenzTv+/nQvIaG7flhxzBQiSD18M4/sbJYEKOIMN16NSl6v80Z6uAuY4j
X-Gm-Gg: AZFdTZcuL5nZvq0kDmb/4bWOQQH85wgHlkWFLxqBRIY0Zv4mAm0XSt1ibjXBsbIwq8V
	y7cGgQnT3Ma8MeF9iikfJBd9dkxvO9m36ClFshE8DMcXFFCELPR8G4NmiH7DGAWzpQJo8Uc+cJg
	jj6XwGAeYwELiGg8ZKarV3mBDp+xxMbardZwnpKxhS191BA4aHK387y+disxSfzWWmPGfvM6BRB
	xOPv8lLlO0tj+Ucgie3pTDV1fDJGLk6LCx6gtW1pxjGOUdZF59FhB3IwlDoUKm49OJjyNY7/xfx
	LGhyg/15+i3f7AkPHfbKeCvEcDiOsrkKYGmiFHENhbd/TiZ3WRVnmMlq9CWENA+OZR2vDYFIAtu
	KkLq59lHhTqyFkiEUNA0UiLtlzBrscCxYCnBLEk9J3Aws2pZ+0s+uTBAe
X-Received: by 2002:a05:6102:6449:b0:7cc:2086:34c9 with SMTP id ada2fe7eead31-7db48ad04c3mr226866137.2.1796758201944;
        Tue, 08 Dec 2026 11:30:01 -0800 (PST)
X-Received: by 2002:a05:6102:6449:b0:7cc:2086:34c9 with SMTP id ada2fe7eead31-7db48ad04c3mr226792137.2.1796758201081;
        Tue, 08 Dec 2026 11:30:01 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm974050f8f.49.2026.12.08.11.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:30:00 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 21:29:47 +0200
Subject: [PATCH v3 1/4] dt-bindings: embedded-controller:
 lenovo,thinkpad-t14s-ec: Add Gen 7 support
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
Message-Id: <20261208-t14s-gen7-ec-v3-1-1cd317a26c74@oss.qualcomm.com>
References: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
In-Reply-To: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        platform-driver-x86@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1121;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=aW/Ws2tcO1sy5bYtB2QMD9F+QpXYhZTfqTiGgY5aZZw=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGFqxVPBHtCy0orzcSp8KxMuPs+un5CPqpnjSM
 SBYebf+HViJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxhasQAKCRAbX0TJAJUV
 VmwID/oCABPQsAjorUE7PwFwsT4bKtbNyvk7mwBEDBaTAv6/srU/i9/ddPdz2EP823xGDuFnKE7
 fCifpOy3t9JfIfLXfIBp9wm3U8gJKfdwXrYUl8MSlqXfjlBryG4QWacIUr94IXSIQj5CmpI9Xqz
 PIrId4vt6P3wch82GftBwuwI7Cgl4nGGM7c7Nf9ZTWeg+ybCpjEkyJJpWc5aYj5A7xqtMi1g7jm
 WQg0sq+XgG/hhEXlIAG6hqcpusrI8iVBBOT2+uOH61Uru/DnONbxX7K6KzhzgSgGvhsnAeN0vGB
 l5lFVOO5Cq3r+YAtFhGrnv0y3DmWqUmDsLMlbh/vp4JNNNRxxxXwRR8wKgQNTJHCg4+ZB/b8uAL
 NAiNArBlOfervFvM5VZxmFhNvEMrnrNyQn5847nc3xUpKzB2UHBo1EACDhcNf7qONoLqFos47zs
 UbAec8f7cAibZZI9L5EFIJT4Ra5B2/sytM0BzPzEp069DRWAfHjtf43A1ODC+E20/w+QqSCKreF
 g8yDe+B1QeHQ7lI5+ev3JnZgfBur0HF75A26pyM0sfzALbmLvL8DFtAJUPK7EKGcRg2AqalwYbE
 ZiLb22mwDKVZKXZbqM9UFlbWdm2IDazsbf5IbYMKfpZFGAnxd/z25h9hRbwFmERQQgzuKFIrUhU
 /gYi158gJcjrjtA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: ZN88SOo7M_xO5Dar9ikUP7Z5O9_oUGgM
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b185aba cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=uZMt55wJAR8SEHwxpHMA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfXzv+ARxL2LYB8
 zVl897wUnpHglpecxXtfO0D2N7o1dp7QDWxESeJ5in1qpL+Ojhnrva2ILI5GrxP/ZCXU0em08D0
 uWb+tVD7LB5/a+AzSD0XWnHNmJJrwaw=
X-Proofpoint-ORIG-GUID: ZN88SOo7M_xO5Dar9ikUP7Z5O9_oUGgM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX8goQh0Wang00
 3JNI/vuEkbM2+08zRxHcU3yJLLTTu85wTo4XsbvC7buLOTXo8vsxfZTkpIP2vHW+SRRqS/YjXDe
 WTGTVFBfidCYBZ22TOUUkaW6QQWMacv+KjktlZkIx1+a7RyMR24txlMVpywvvQw38ty5fWytr4n
 gFVGRC7XujckHqf9WCA3WAab0pVhpjAObMSRrb+rsovL2EMXStU4wHCj7FhdE5GdMhWZ15FAkVz
 RarBSQzlKQj+aiON84S8rdRnPyNKIIh9wKL3bwmbU7beU5gC3/wYgRn7TDkD5Pz6Kd9qNbw6Xaq
 tZI8o3WEVj+Eo7nreojhZ9ASY80iZcgRYGhJ54EZAtAp1xIAr9uKdPohjUdI0M3AMtHdcVGLnvR
 cP2iwI+T1IX+gPHBHipne4hnrKrEK9j92rzBFb5uEEpijVN3/aH592I+zHqBm1/7DHBg9B27/yt
 HVaA0joFewOsZtOd8zA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080070

The ThinkPad T14s Gen 7 (Snapdragon X2) has an embedded controller at
the same I2C address as the Gen 6 one and reports the same kind of
events, but it talks a different command protocol.

Add a compatible for it.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml b/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml
index c87ccb5b3086..99e5e7ae3cb6 100644
--- a/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml
+++ b/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: lenovo,thinkpad-t14s-ec
+    enum:
+      - lenovo,thinkpad-t14s-ec
+      - lenovo,thinkpad-t14s-gen7-ec
 
   reg:
     const: 0x28

-- 
2.54.0

