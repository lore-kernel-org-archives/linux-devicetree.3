Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032067;
	b=ypKTvWmxxOGZtRjNY2VznfchITwaf6TcUomvWHPKWZxDkGbSmtovX3KgFRA2CRFD3Kf9
	 HQP4Z9UdGc5zql3C23fLiy9UhQuRp7471oxufmCqQMOHa0dymGT80gC1EUiXUVC2NeaAf
	 0z2gQLDWfLbW+L+OmRWHelfhHJYf4LE0xuPaxcpLI7j7O4ao9hGrLW/3NZQCX61QCHozo
	 r6s7jHIPGhMX38QPzO7L6CoM4Lbl3kWdCn7gy7WEPUieC1ApYuRaXblDjae0VwX0v1nnx
	 Oge8pzM5I0EpovZ5i89daJy/Iw9T+s0mw2JiuAitBF6lZjc1VXbyN/vsXPcgVRSS9Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zkzpw0FWDTU34WMHESXNTjF6g77hYHXw/dRrU/Ak2kQ=;
	b=b6mcX2qvutPuPapo9a1KW3M2sOTNvYB7ed7fk4ROYx3tk0wMRiyXdTGP+080Yd164aQU
	 mKX5Ul68++FsR/4Deqc6t5BWqcr2lw6mlEwxJhKorZbQ2UvEAEQQDwFOwFZ4bL8WHpzMZ
	 vnLIjicLcdUunUrc4lmgEBsKmBeThbgcYVPp6vRyqOC7cazLTO/dZegobOLKvago9ReQ5
	 X5DHl7o5wJFufggtg/nBEoOMXg1gc8f+ACZmxp/ON3zLYjiISihDVu8KCmY/sMX7EQng+
	 BoYlseRIy46Jv3cXRW6WRea1+MwcDiZfpfU99NHRUky+JOsSYU7z8xNg/f64ANVA1uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iH7onXC1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwf6WDQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35685606A68E
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35685606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iH7onXC1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwf6WDQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V0Fj576169
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:47:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=zkzpw0FWDTU34WMHESXNTj
	F6g77hYHXw/dRrU/Ak2kQ=; b=iH7onXC1fNRjzvPPc2lTtfkgUP0EWZbMGGTNme
	y1pqZ6Te9oWSdAWRY3GktPXugzlBZX4+8bmj8V548bt6kZFI/hSviD/f0YMqHUJx
	PiwP5qPO2OQ4V+MGoS5F5YhIWFsf8MVkd2nqFXQfRObnxUxlbxuHLITfEXoliZCO
	DIv6VfQ0EkiL45yIbNrbkzOlZKmNquTypys7zTLp5qkQeVuK8CWcrYKzrpwfWYG+
	ZEn60+QQHrJcwg+4XCMPvbcrP7KBitKV2x1HJO9DruZVHC62VQnpvbQ2g4MeExXK
	HNQtAytTBCpPFWEgreKySJ1zvCQSNSxsDDdtveFQPT0+Yl2g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgm91-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:47:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fcso67972085a.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032063; x=1796636863; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zkzpw0FWDTU34WMHESXNTjF6g77hYHXw/dRrU/Ak2kQ=;
        b=aGwf6WDQuqS3jXpLG0p/NGXc06od8gfn/jL4we7ZRxa0XysyyMg1TfkjU5OWCJ8ekO
         +7FmVA1upcVq3aDQrxb2QFJ+in/ljyBCZRPF3a7v0s+XrB0w8wqUcI3Hr38XJ4e6ZHve
         vn4/zDPRu+H6iVPzozz0ZZgFwfY3QC+AUZOPtkPxaSzKHiyLrM4R54GbAcgVPmlcbB7C
         vOHcI5LrmuFUfb1HRYMmnp3AvxHtTDWgSt5NxT5tL/TBQN8y37g5u+ZvQEly0NF0KbBV
         xgZkgsLhRJGGv1fm1JU4fmEUidL799c4HI+Nf79B7WMcniEHkCQM+V7/YBGNdE0zUFMB
         18dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032063; x=1796636863;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zkzpw0FWDTU34WMHESXNTjF6g77hYHXw/dRrU/Ak2kQ=;
        b=QppmbngW/4uyoKpcaNGae0Qx2bD/9tPcHXpolObSzOeLqarKhWDJL0xrKGN2O//nHW
         bsgWXSrueqfZUsgYrXi0rvr6xevtXqdtLAp1IfrHQ4UwgGs/1Ltrcs9q9dtO3lS5OnhH
         p3lSng4Dpm8roTeC396EA8z9zWLOMKd9xAwd31FNqU7cqAl3tGZbFbcbAzt49qgcQ1i3
         d8AA6v5WIUMZyPK3L0v5aYkxKbLOUyE6fbCvdWuXe0ZQG7KcXut87PnfuAdMY7FWkQDq
         a/nLM+NLv8Qbcgn0xSOV+lL7eK5HsN1h7Blsamklr5I0/rMwpcSSrXE6MNlKFcuzz6g/
         kVUw==
X-Forwarded-Encrypted: i=1; AL+hErG/I1aqeI7mCzxoQPCuGQ3KnKyX47t1FOAxCgyimuZj5viv6HQGsqm8YFjBSqEXUU7DCCeV7TYqDIyN@vger.kernel.org
X-Gm-Message-State: APuU4Z/h1P7gpGd1ALCrkaACEjG//xlIyAsif8I4BwFLs1soSpKSZxkv
	hUiI/RW7uJ80gavskyZ4Bvol/61LpsHGCb8JUkopYKnhHM0AtfuyZ7nju1mU3VW1V/wi945a5vy
	rUeZdCBXFunpA6JpNgUwxxB8MP/rTMU9Cqp1YstiA+KxQjXM4wKRoMz4x+GXzuqp9
X-Gm-Gg: AZFdTZekIlO/xIMV3MyXzQSall1bONXfhzLsRsqtU1eYZuUzADw73TJMlrndB1UdX6n
	e7Ot16vzftyS004uQe5GR/6nH39a3trFksyLQbqtGRS7pgAIHK6y51wn2yal4BZmmj9IMI2Ha9o
	6Z5WaCbNYSQXg/lncABFnp1v67mMvkO9iR6a9NVJula2931kzALTjSH78k/NKM5WV4gi8MRoJwI
	QuRI2FOQaBxYxwAUqz1x0Z+4uGY7+2JgNKI0IAd4QNGFSwXXrfWAxgMb7Qohw/SSzjhq3CIdqdS
	j7SYa+AV7W2C6FDdPPwFRfx7jWNV6GIj9aIf49Z7VGGYjISziFKCMgziaLqT0TjOBBrHkZ2Ggsd
	lChGNKgHNuHZnH3rMoYOmeDXeV9qZ6De568gx/Ur1h3Yqr4uXFjKBCjHi1KeoZkyiZipQCZi0pN
	pRXS4U34YCcTLkl6lApKwknrbZsTWDFHHaaDMGmex9Kx+Pwoc42ORMu7TEIa3AVdI=
X-Received: by 2002:a05:620a:4008:b0:949:72f0:cc12 with SMTP id af79cd13be357-949baa151a2mr6328564285a.64.1796032063399;
        Mon, 30 Nov 2026 01:47:43 -0800 (PST)
X-Received: by 2002:a05:620a:4008:b0:949:72f0:cc12 with SMTP id af79cd13be357-949baa151a2mr6328562485a.64.1796032063002;
        Mon, 30 Nov 2026 01:47:43 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm850814515e9.12.2026.11.30.01.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:47:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:47:35 +0100
Subject: [PATCH] dt-bindings: watchdog: qcom-wdt: document the Seca
 watchdog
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
Message-Id: <20261130-seca-watchdog-v1-1-594de8ba2b95@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADZGDWsC/x3MPQqAMAxA4atIZgv9oQ5eRRxqjG0WlUZUKL27x
 fEb3isglJkExq5AppuFj73B9B1gCnskxWszWG0HY5xWQhjUEy5M6xEV+sV6P2jjCKE1Z6aN3/8
 3zbV+6oBvC18AAAA=
X-Change-ID: 20261130-seca-watchdog-c5b2556013ec
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=1pnHxQrEBNSKtSMrliU3K6kUxBqaNhAPO3zeLOyv37g=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDUY9mYJYiYvoL0Wh0iOPLE/BtPOMFmBs4ywMu
 D1wMn7I58eJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw1GPQAKCRAFnS7L/zaE
 w49bEACMAjMFlN7BQ8EDZfx6YsQU1Eb6U+10gNAeA6Jb2Lu465EtzAnIbJ755kjLLgOh3mPpK+b
 XODKGAMgE04Uqwa4lKFlzaQ9cJfDxUBdbBGdKXC+xfsxD7AFKzG6nsS909JO0nuIR7YA6G4Ut+7
 NIw0jhE2ae2PR92iuwOyYJ9tz0hYcCWZEDJZimN2AWdiDkAzvkuXcy8jfuWb4A8E7p5fpJ9kS6I
 3iwJTzk2F1CSk6VioSShoFGX3ciLsa9rYyyHFkpjcyjg9ZpGX+3LawAlAQjRuLx2RQlJJwUXhSS
 FXszZjtW6x/JDhZTPHK0Qty956zHYyNK1dk2GZb7qKXU6wHZpfsBUPBddhtCNV3ShWz1Bcd77nW
 piVWzbPxF1QQXqnjKnFo/MMgiZXB9s8MrWxsHmhQEMFwz6rWAWdcbmEyrYLnpYNtMExUDdFDAsA
 Dq2vQiBG+d1oEyq1xc4Kf5MZRtY871hw3s90kElvfwkI5+iPZtX5cacaQ7Dla8gVpk+Jjs2BAW/
 uBcftqQhfiDL18etuHmNs1jqysCN8pDpnICd4haKCLMPGIfKnYPDx9mdSmORF2gx5xMzOen+uxn
 PvgfeXk8LBc5srCXda+Ml9/tYu4GKExAPrrggOgr3eDw263bYqGb8wR/DhGcXNC2D7tQkPaQZVa
 oyQ3L/oZAy46RiA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX0Q2E8IrlGKYf
 W1R9Yq8BfpFhWwo4K7iPell0/FmrD+x3QllExOoyjhLn/w9Vh6d1kU9YvYpTk3xq+/cdgBKz81Q
 HUNdPVeOW1IxLzxZvRwgCN/46T9/W51LagyIgoWzeBWd35YApjuUh+A1l3bRc0iXPuryY06i2Yu
 kUO5iWioI5Mm5As9Nq0EqwQIeHcjPNjb1IAqkL01nIbVUL91Si8jt4zZjYwTlKcjPqWOir53xlJ
 kIJ2DY05+Uilqa5x6hWcX0F3n7TFvro8cT/+E6lIpiiuT9WcSYPVWNJZE1swfvyP5dauS70Vjo5
 P1REMdgPXN4dNWYJLPA/0akySvZKURbVXcESdRCXQntURvGbS/JV9TWRKMLfFUt7DXXpCDeH1SV
 rRUIWQgkc6HUOytQuQfdu3UfMbOrUlRx6nnFMUvAjt3XA6D9ZMq+raWSYHGjVKD1Zykk/iWCZb/
 j9g9jK4EfrRq0/MVB9Q==
X-Proofpoint-ORIG-GUID: _dqhxlyQC1xXy5VXSduZifRrWW8qL9AU
X-Proofpoint-GUID: _dqhxlyQC1xXy5VXSduZifRrWW8qL9AU
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d4640 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=TpopLEdKQIWrdsiR3d8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX7GyvA3nQw1RT
 nX1rQsVsHa37b9oGbHFyoy8Rur++nVBmmQvC65cAxCcQ3CVF1aelIK3rW54lIQpRXMbntUrxOcP
 /pF1LF7iHm8c5EpVwsDgx2Oe8gHeXCM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038

Add the compatible for the APSS watchdog on Qualcomm Seca SoC.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml b/Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml
index 768d8064ea6995c706820aa78b604146606cedfc..c026d516a3ba17c708a93565a17f2d4db98d9a71 100644
--- a/Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml
@@ -46,6 +46,7 @@ properties:
               - qcom,apss-wdt-sdm845
               - qcom,apss-wdt-sdx55
               - qcom,apss-wdt-sdx65
+              - qcom,apss-wdt-seca
               - qcom,apss-wdt-shikra
               - qcom,apss-wdt-sm6115
               - qcom,apss-wdt-sm6350

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-seca-watchdog-c5b2556013ec

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

