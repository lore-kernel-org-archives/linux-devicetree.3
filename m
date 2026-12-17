Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528659;
	b=KsS4jvagRsLahs97eEAcZ9FUGM6bO4fxRTNxRDBUlt0h1YIi9VWKCSYqJOGWWP07NdUY
	 YxzwWzPCAJUFpnpx5CeFmSuQNR9Bk64nNAEDcjp5rf5h8YdFKwwM57cW25jzRi4jyjaGB
	 mp450GnlzGWf6Kdf9DvZoqhZSNiXu4J30q5iJB/38ailqh+qwh4nFCq//R1jlc7c2Q7Pq
	 MfvLzG0zs+VEE5WHWXjnMsDeFmZbVcAF8Q+e40T/58um5+D5Fq0vaNPPTq1aM7gvM5kUb
	 yXgYu/EkSKalzH9tkRhDb4f0utnFgYsX6X8D+dU1oavBfoAjNVdFE+BPwfXAWbJOBrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
	b=H0j7BIEx/gwD653avTMnbq78kgt5zwkDSf04aBGFnAGoorTer8xcfcJ/auUgBYaJNUog
	 UDsuNKArV3CtpUCOL8rPw+govQn3VkuYJHolcxmXUduLmrZtEhoGY6M6noIfcSnoK7n15
	 ut3/rA8ZJtTvMathMwIKnt2sgAW9ZB8mpfJknh8e5P8ltBYSpkuGiFolySvDIqU0ITjrW
	 AIfOY0FDcK78W3bXvTgB0SnnluKuLBGorfme0PXlbxjUnOouqEfhXp9HwiSR0ZfWr/ciB
	 I0UsOScUMky8/Tw9M0JA92ZDfjLk15apuRsMTjgW0IcSA+ZYP6sWsAiEN528ozqpKJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AjtQW/ry";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MDQ9NKo5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A6A606A68E
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A6A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AjtQW/ry;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MDQ9NKo5
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH99hi046507
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:30:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=84wR613KeQipJEUgnTdW+i
	nO+5dISwGqCq1vXZYNs20=; b=AjtQW/rySRe5MiL2dsbM2Si2d6VK/6KhjXskHm
	+jZXatOdVed+0CFc6BBlct37jvoeqDUEBJOhEcDobBNUJnmBM2qJ0YDw97VEcoiw
	a0aHDOdHuTuhOfKzNzzuAnYmGY5qoWIaREeuElbh1qh72Mgr2Txh4sb3CInteiiV
	QWfKu0hVu3jqGebsxdrWsWQBJWyIl31xQxThtzqOy0mXu5VpcxzH3VGvUdwsE8ya
	keYq7duDBauFzzRIY3XuZNhzLygTjFHM6fknCbR7U7tkVrWWVrzQDZhqTffio4xY
	uJA94lj4/FtNQdmwnAy5rj56tB/WxhLJ8pJzk0AL7FLOrK4g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgkanp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:30:57 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e09c4d687so172813385a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528656; x=1798133456; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
        b=MDQ9NKo5VShQCe41YEL4sbPC9hi4Auo6dsSo5aP9+Feh0eULPZJR/oPYnjkNWaH3X1
         RdBYGO70Y062DmTfQCj1H9vTFnQNmMSVmN9AN5hbAFCbdxTXEPTv4Vkce7znkxVZLoz/
         7y0cJSoXBdE6PDyzNKPtSXpUWDQezxQKlNm6PDroXrsi3qlxbi0YbtCkx5V3mJ8RaKPr
         gL34csuWDZTte9rDYnJKCMtwZcjBfF0OYRW2jAtsysp5/MCC+9a54pFKpJ16oMWSiHd6
         G70/dG2lRnbcbhtQ1jF0qYy45n67DfTs/lqy9WDmQx+BB/nuiY+egBgfTbFMNx2d68PU
         Sfvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528656; x=1798133456;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
        b=BOBWUR34LP56nfkxO73ppvwodnLd0IdUq1eGE9HBdTUCcdt4uZEA+cZeAgWYUXLjss
         98C2j/EKBjT1Y+BNXc95MMPMQBX+rPbXFP6eAFYqYnD8cZQuqRlDuDkAvd5dXyrqxD7V
         dX4rf47N7XfIOoqShjl8Nk3nzjf8HU6Wp2FgXA4xB+I5GCVx0qPAvEjLUUFcJaQkYQek
         rESn4Vaxkr9SnWVPyYXLLVtbrmt2For2uAxH+tmiFjeLPl2Bmud3uv+9T9jqxboygE2T
         DHjo/lYHhFgudehgh4qNPP2/ffL17ygW6x02RFdsCGljRsShxzgKtQsV7/fnkZCFS4zo
         3F2g==
X-Forwarded-Encrypted: i=1; AL+hErHASsxe5fcp8epuUeNB5Kevy3oeGqjzmr2RAZFt/FB5w3gIzmJOreujYHm0zT/VVEa3U/K8k697ldI6@vger.kernel.org
X-Gm-Message-State: AB4q+uEhzgEASRzoLsL69Xb4lcLOUveKgrCH4AYIXvgugS5DWMNr1ODj
	J016quzpQB4K7N/mK0CmzHmX2zHhR2BtRvTvPl7YPXfCjlLuWDalJcJPXS0B7nmzr/YYujGfLsb
	7FJDBN7hFhWTTVb6HqOexY0FCNR/9ltXPd/jVKtY6t9mrdwoKN6SVhfUTzi6WvdnO
X-Gm-Gg: AZFdTZdAqwu0MOmd/OfOEbS/ZfhT75Ts9JpqaU4Whf6k9lh/19gukOoP8Mhl5QKTVSL
	98VJZ7yFfj9AByEvWwNb/UgRk34mpSxobYeXIa8d9welcCt8uyiO3cUjLSdx+bDh9kG3GETSk7y
	iq1tfBZeAg5tlGe8w63MF/w+zs/CHEqUheHrHguufDus9Z0EKgKyW1cdSf9t0RtWedG5aQ90ZEb
	nSsAeMPQ7g8pDdWIR5rBrD0E6sG4w/O1XB6zhHkMh9NMgdwiAU3pddEMx+q3N8LhF/vn3cdPOQQ
	PGLfyrfhEeerDOj+Gj2IVeOpxJO0FL/2AvZx8V2f0eR68nOhaPQxqsiTp1nVyyySdjEa1OOYHwB
	fhCQvnWBMyvpE1rmierCs3wLmiZ/qqfd4lHfMY7a3nf24F3+Ya0R1/jd6CFQZs4Ja9yvBMXEdQp
	ZlzJa/87ohTrWm0Xivmuvm/NPn4VF4IuNrYTeIslmVfU/OTGPHQv8Us46xImX57vt7R8G7u2zQ
X-Received: by 2002:a05:620a:a813:b0:94c:a370:37e6 with SMTP id af79cd13be357-94f11d05073mr372514285a.45.1797528648633;
        Thu, 17 Dec 2026 09:30:48 -0800 (PST)
X-Received: by 2002:a05:620a:a813:b0:94c:a370:37e6 with SMTP id af79cd13be357-94f11d05073mr372460885a.45.1797528644438;
        Thu, 17 Dec 2026 09:30:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/4] serial/pinctrl: qcom: Fix UART RX pin being stolen
 by the wakeup IRQ
Date: Thu, 17 Dec 2026 19:30:09 +0200
Message-Id: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACEcJGsC/23PQW7DIBAF0KtYrEvkGRuMs+o9qiwAzzRUTZwAt
 lJFuXsh3rRSNkgffR4zd5EoBkpi39xFpDWkMJ9L6N4a4Y/2/EkyTCULbFEDQiejQ+my5HCTpje
 jtp6xNZ0oDy6RyvUT+zhsOS3ui3yuQm0cQ8pz/Hn+tkLtvYRXkK3EEcEzG4Ua3+eUdtfFfvv5d
 NqVQ1R/xb+C+idgEfoRBtLMvVXTC+GxjRjpupS18za3cDaRrKWQ982gzUjKWTMAjayM9tyC5n5
 QYAbubAese+Wmgj1+AeA9JYVLAQAA
X-Change-ID: 20261213-rb2-bt-fix-84896acf2083
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3034;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=x3XEWNWztXw8c7JW9CaNjk9z39p2EuaPehF7+h/fOAY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw4JaQTAM+L9SFrHI4rGHgIKDl2y44K0ustV
 hZxWLmflaSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcOAAKCRCLPIo+Aiko
 1aR4B/0RFRDCWuENMlwqqtto79nilbKCVBsmDklrlba+kag/hAYpXJPpLq4vvK/80yYQRBdbTJb
 31m11lK+Uz+Iz14J4ax44Tk2+NBAkcdyNntdTtrFPe/qP8mneG54Rzeg5IHkejSO0Jg4RLK8LR/
 kCoodRkDOcv3MKbRzTbglkyXN0DkR7mfxAHGlkZRKYsgwn73bMeRVm/NyVmvXKBEO210bFmbsNp
 pyPZ+UQbLviXXoMRTLYnKtXpHEN7D1tSmjYevHq254MqZz6dgFxTavkVlo+8ZIt2oJVrvnNCgP/
 wAUde+0+1958lGPa/oOf8C4Zm17vN8xFM6pzT8u8uNIqsbq4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: xRF2ey3fYRWDXI94lk2NsnLSgEIXTFi0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfXwPQ/Lf09SghK
 VJaJPbjVk1fbM2eU7hdPo7MDzAq+YT7vzAqC03b8S++xOCBmZ8aE+zjTSkLAZU1T3AF+a+oxvkC
 kft10/hOuEmi3hj6FSupdXtYGpy8+SrxLB2fMd52kSrl2AP5ygomvl/5RJV1q2U4UwzjevCEibC
 8Cu60JwOTNGuJgPpEz+I0xaHf38IMe5pL9SahNB9cx07Ou0ymSub1dhL42V39qKdy+1LDCjd+4q
 DMk8ltu/HF2XR1eqT1Kg8MM1yO3OlLeYcaXhhfAepUeYxDkLXFfu1/ZSTJ1XgnC9Vg8ItV3vUXB
 aSGbp9Hhig8W22HEr6iwZWq2LMljPDU4oa23ntky5Ylon/tg32K98ThViUndFqfATDFa6sKe9Me
 HitXaZycQYzGUUrhfteaHh4BDkUliPfqoqswX1nyNEoOqeNd5UQL3iND/Lo+hG9Y9GEI60E8F0p
 J4N5HqvKeVlT5+Fs8MQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX5owpqD2Vn6Ds
 gNYswyLc/TqF57/lVKUhWwyzY6EMlXf98FEphpTpYfvulwLPIH2QUpBOX0bTwA7knty1hO4VAU9
 FhLtxVdPCuFTbcck8/AxRZD5OeBiRvA=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b241c51 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=ag1SF4gXAAAA:8 a=VwQbUJbxAAAA:8 a=87GbnC0rgiEDriOnYxkA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-ORIG-GUID: xRF2ey3fYRWDXI94lk2NsnLSgEIXTFi0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170069

Bluetooth fails to initialize during boot on Qualcomm RB2. Qualcomm RB1
and RB3 Gen2 are also affected, but recover on the first retry. Requesting
the UART wakeup IRQ silently muxes the RX pin to GPIO, leaving the UART
deaf until the next runtime suspend.

This is the second time RB2 has been broken by this, so in addition to
fixing the GENI driver, make pinctrl-msm warn about such requests. In a
few releases, once the remaining users are fixed, it should be possible to
reject them.

Shikra is the only platform which has the wakeup IRQ without a sleep
state. Its uart2 isn't enabled on any board yet, but fix it too, along
with the wakeup IRQ trigger type.

The patches can go in through their respective trees, but without the
first one the second one triggers warnings on all platforms which use the
GENI UART wakeup IRQ.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Skip the wakeup IRQ if there is no sleep pinctrl state (Sashiko)
- Count pinctrl claims instead of clearing the flag in .free (Sashiko)
- Don't drop the claim when a GPIO is released (Sashiko)
- Add the shikra uart2 sleep state and fix its wakeup IRQ type
- Rebased on next-20261216
- Link to v2: https://patch.msgid.link/20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com

Changes in v2:
- Track function-muxed pins in the driver, fixing the race with pinctrl
  (Sashiko)
- Link to v1: https://patch.msgid.link/20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com

To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jiri Slaby <jirislaby@kernel.org>
To: Praveen Talari <praveen.talari@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Linus Walleij <linusw@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Komal Bajaj <komal.bajaj@oss.qualcomm.com>
To: Xueyao An <xueyao.an@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-serial@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Dmitry Baryshkov (4):
      serial: qcom-geni: Select the sleep state before requesting the wakeup IRQ
      pinctrl: qcom: Warn if requesting an IRQ remuxes the pin
      arm64: dts: qcom: shikra: Add the uart2 sleep state
      arm64: dts: qcom: shikra: Trigger the uart2 wakeup IRQ on a falling edge

 arch/arm64/boot/dts/qcom/shikra.dtsi  | 35 +++++++++++++-
 drivers/pinctrl/qcom/pinctrl-msm.c    | 87 ++++++++++++++++++++++++++++-------
 drivers/tty/serial/qcom_geni_serial.c | 13 ++++++
 3 files changed, 116 insertions(+), 19 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261213-rb2-bt-fix-84896acf2083

Best regards,
--  
With best wishes
Dmitry

