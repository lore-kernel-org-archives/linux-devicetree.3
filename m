Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239239;
	b=ACJP5K9JLhoKNvfpSwu187UKSdA7RSCKGzKNtutjqg2Y7TaI6W9aseSCImCkJVdJHLYR
	 EkKWM16pdYYMbr7QMFake7Z1bL6mCJ6FfkDhXJF0CW3Qpl9igwXH7wCnXXnOF6TZw3hU0
	 +isE1awaD3oF9g17UNNXOc4rnSAcC7Wv5HbEkWW+aF65DQS/vMEK4wm3M/pLw5sBEz9Md
	 FJSk7n1f41OqXsjRI7ja4gibHtBZRXvv7ia0bUBi84PaQPvlAYFgwCmWs8gfXNSN9cpDY
	 +HtAqvETctg7OFj4u4H794T4pfMwkquk9hmG/+48ud2l6ieYfZPyo6Adcni6vZmYXsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239239;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wNmBQ3yKl9fOshnhz6I6CKtJhHlgbjXk6F0+YnV0Sf0=;
	b=oueZiO6aJoiil4zhAoCqO38jT023GffSGaRPlvn4UNvAKvJB2smPP24xeR7ejXVobOYV
	 bvIfaAELquEz90cbsnEiQVm/uksoBRE1NF81y2cpRrqjAIka+8DG5gmVQd6O00Bktv4Od
	 oT9YT6m77k8z762xUZiG++n72htF97zhRIWCpfD1BXpKAbtVPHPnbvIZzAjYp9xYwme6K
	 jgelnejMsrBLB8kHtpFcxZiVL2TgIXjJUp0cc0qxdDqjvcnvYggc3wEYj3AUxVkqIgc2C
	 27mzVjpvgBqmTwuGIX9cQvF92npMc2Su2NpjwWmTJmizZNDUiQvCJiBC1QtUHRoxkvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LgIQw2qu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLucARlM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A612606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A612606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LgIQw2qu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLucARlM
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VBfF3409036
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:07:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=wNmBQ3yKl9fOshnhz6I6CK
	tJhHlgbjXk6F0+YnV0Sf0=; b=LgIQw2qu6zD/IBWvG6K6VbJo3AMsD/5qJj7u87
	Zibp84olcNG63IF7moC7n18iiqtPqz2EeTCa6KNATY+BtQqiwOEwW/BneOwFPLwr
	uR1nD3VQyiEKNZyqPTaKjUsK4bpjqRVCvUVlvEpR2DZ6bZFFqirPIwsyfeD5X935
	b/kiLfEzNGQvR9xSmsI0v26uTxLP/kaJGopRAOAqDFFFSnWxCxjdoxdFDQpv70P6
	tOUIjADWATw4uJLnPkDJn4u6APUbIypZFFwjumLJagZIa0ygVcWnA12bg+QJRRGS
	FhaUX89KhSuM2T3QWXEVV7ymFIUDOzFWJAZUgROHfj5952Jg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqw6ua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:07:18 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db2b6d1803so2579108137.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797239237; x=1797844037; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wNmBQ3yKl9fOshnhz6I6CKtJhHlgbjXk6F0+YnV0Sf0=;
        b=RLucARlM1vd5VEa3UiZk92XG4VH7Lw++tKIP8ozeYqXqMzPE8o8gsKr1g9K23RjqwJ
         qwsrTJo6yHrlNw5Vw0aRvc5dytsG2qPoWcaBnPw2AHfpWCB6VxRVr7FUQdPLCw/EqJtX
         udUT3jPQAGIz7riIv+HFXrl5v+tLSafM4sYY+NzrtE0jh5yjd+qISEimUfAuZJUpuaQq
         kpNeT0BfSmdNl36JZC1NasvH/JOuEFcA8Ti+z8jerAWCUGpqSA1qfWIDfCtDITs9o9AH
         VN8G6Vazg5A5OTIDuHFHVqp4sm5Qasr1nPUbb7cK/YOYMSBuBQTLFo02LR2bS9D+Uu+i
         Jw6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239237; x=1797844037;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wNmBQ3yKl9fOshnhz6I6CKtJhHlgbjXk6F0+YnV0Sf0=;
        b=zsgvbUrXKBiYh7sPrDV2iJ1qXB97g9xFSUouU99iMVrwV9qj9dbCr948sYhm4EqtVC
         qSZJnCrC4xtYouCbJv1Gh43kRua3Uo6P5/Z+v2mRlD9No4sqBblg7qdlflQUn8y8Smpt
         2o3PcQc3luvQbV3csqDmp9IXQYBvZpflaooQ5YsQ4aGJvTN5OvyBW5DUbYlTIzZVamAW
         6Xtz4XKUUgrulXrqq6XqEitbsMyGKyb1wc1fF/l046vmm/4SmK1FY8l9fR1+5ll2PA3t
         jci0N0Crrpa43vLWljfCIA7qzhC78Rvrpos3oJd+X3yS1gtzdv7Ku7ucdrHoS+MzZ6J2
         +0/w==
X-Forwarded-Encrypted: i=1; AL+hErF44XOOZhS9HoAWoseHYzRtG52JohrQBhGiXIzzs6RZxqQ9/6t3I+DNVas5lUABrWpVs2S+hd1ldZ4W@vger.kernel.org
X-Gm-Message-State: AB4q+uHC9oyLAqzbUl8XnQ1FfcDTV7U61gtviiRu8qiOsXqSf+7lIEAs
	oOlpTjHCfgVVFvW3RHYt1SXdqTwRTBrZrqEHnY8Xlmo1FiptOg11HfdpBRCzA8IXDBUe0/NCXwh
	1EyfVlqKgsSZlpyX7vXHWAbk7RNVsMBmNAQu2W2R2e63jzcjWBRRPBMu6Qg6drC/M
X-Gm-Gg: AZFdTZdXn4zLrp9uB1y+dWeE8Rrr/w3QPVQThjGtrEKwDX9XN/ssZZ/2HZkg3dcZAbk
	OpOZzWuwioaWPsFFS2EMbPGAN0jftEawhmjN1vxR4XiGCWE1c6bRqHQhyJc4nRDr2UwyLuqHDce
	eW7k27ygnijMpj6U3QJDWbe1wMA6T2Scm8gpK0I7k7DuaLgIzTNxfDfdLut8hfeH3W4zk51zEnJ
	TyH3OXIgmABgQ/DnJgWifYlo/Q86GNixkl6ubu76kboonTmskZhrlnhsKSE4+JIjeGeKOTjZpVs
	jCXV7lnHlbKEizKLF9u4K7pb+5b+RxAtET9UPzEubHrUCFWunfng3AuCQf4/Jbtn/NTdkpMEqJ/
	XuOFOvgpgpTKhQmsKy1Xn/+/WntfL8YOHBIh52IqMzpKa3WInQWCd5PA55eLUh5T5p6VRyWNQgK
	QXOfm8tvJxG0th
X-Received: by 2002:a05:6102:644e:b0:7db:dd6:36d7 with SMTP id ada2fe7eead31-7db88d1fb71mr3458847137.23.1797239237398;
        Mon, 14 Dec 2026 01:07:17 -0800 (PST)
X-Received: by 2002:a05:6102:644e:b0:7db:dd6:36d7 with SMTP id ada2fe7eead31-7db88d1fb71mr3458839137.23.1797239236938;
        Mon, 14 Dec 2026 01:07:16 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a152790sm8959281f8f.5.2026.12.14.01.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:07:16 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:07:12 +0100
Subject: [PATCH v2] dt-bindings: interconnect: qcom,bwmon: document the
 Seca CPU BWMON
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
Message-Id: <20261214-seca-bwmon-v2-1-ca0ee4ee690c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAL+xH2sC/22MQQ6CMBBFr0JmbQlTKFZX3sOwKHWQJpZiR6uGc
 Hcrazc/eT95bwGm6IjhWCwQKTl2YcogdwXY0UxXEu6SGWQlW5SIgska0b98mETbK6WbwdZVqyA
 Lc6TBvbfYucs8On6E+NnaCX/v30xCgYIOpJTV9R4bfQrM5f1pbjZ4X+aBbl3XL1r5r0urAAAA
X-Change-ID: 20261211-seca-bwmon-6b5584fc3065
To: Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1348;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=jUp2VJ+mkvzEDpGwuyiB/wEa4WlU3vYzP42XfWG66Do=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrH7HDhehf0qaLenNG6i2CY2bW3RBxMinnpnWhG
 dasjjBOkVSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCax+xwwAKCRAFnS7L/zaE
 wyjwD/9CyeavZHC0JhiIYZMg+IOQ14x0iyJKa/7uMrlnzgcVCejsk30Mm9tagOfYXcCefBkNaE5
 kDgSUx2JQ+O2h6VvIkvHiz4ipsx+OynhSIe7vJvjcl63BqYRe80KuF8E/od9Qi9tbgp575ApQvj
 acV3YQwDCzFEJejKmVA3uG1OatrPUUlWLcuZ9ACkmYxDMV2+MBTCuzZgGsBS81wQrfBeOtAoHXe
 kJlcHAeH89ksz3TD/xqB6v9DiyMN9aFpCXWAXPOFux8/A5JoHKrJmofehJ8NOsRW5Cuo52A3/vM
 kchAQ5nex2x/VQfbgb8JwhqSRGCfHp8A006h0U1gyH9BcEu4pCZh5YLLD1VmYry5OiVYxd8yC5w
 +3eZ98+9udILXVWXioOjrUJ5E91I+MXUmhoGdZsJUnIVyzgYNND2UgaWpPXrCi0DMAtMPr2RZB5
 NEWl84X5BRIV1zuZQelAnHcnj7TXjhBI1kQMWV7P9mXhpPTBdjxxst/DJ5fneSRKyJpAZc+7QhT
 NB2jyQ1dUKL4HLi09aOvy6yffDG8JPleM+w++AUaNjjJaWNBHIsvtODVte0Rx5OKKUtMT2uCacR
 Nc9TKPxg9BDSv2WKWl1DdTW7d6xPATeIdPr1aUWu1D2KSLb8m9yYQCkTZSIFRVlqQW0z5s0CCZx
 H+diyZKDMv05d+w==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: QyZiJAEs_9pdGHexcwe_tWzpI9hmuwa5
X-Proofpoint-ORIG-GUID: QyZiJAEs_9pdGHexcwe_tWzpI9hmuwa5
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1fb1c6 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=ZXySzrh9GhvuFQLzXqIA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX2pS2+mD9BMY7
 Q/+OiMes7Z6xdSKtY8DjqysLSq2+vIf/ZUX0lOMq5nigAc9dskMRS6IflxoE38tUX9PPtHsRNDc
 t09sMV9ACsR55b+RlGl+8GTPLc4Vsks=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX8CfNHm2sPTT+
 6ACi0mVTdSKhY7sHwTYfTQF/AavEIosoSiMZTwx+3s42jevM5w8SxVwjXr/NsrtYkfHGUPwDrru
 Yc+a2BezVZSEXLcjYdDdPmzWA4oYwoZr/5rDIoGXXoogZa2DlUZdqkS4IUyiZwKy0aFS6jhF4v5
 WrsTi5usM4e4saHj7PsYDTl8IWAnbwu79M6i21eKVIBcmVJUkMG5qUnhZwyw2XDdpkRJbOCFOIP
 nLuKXtvNW7jJXEP5HAjRxanYwQq7LG9OVU+A/xnVxXE6fBQSHm9EyXOwLvDNC3e6w9zaCFuH3pI
 wmyMHvvJo1IOTF4lQ6fwF5PgZWxcVXZxAznENwtXcZq72sgyFZc7gCptwkJCO0so177yYABb59G
 qMCvJZlVtV+VQV9P8FUVb3CIDAngcohNhSyJiQcq3y1EBbHkFk3C0ecpIEn9rgcfGfGx/pNBb2a
 +Xzwu+SdTzG0KxLj8OA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140036

Document the CPU bandwidth monitors on the Qualcomm Seca platform.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Put the new compatible in correct alphabetical order
- Link to v1: https://patch.msgid.link/20261211-seca-bwmon-v1-1-e9e55c837148@oss.qualcomm.com
---
 Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
index 0f7f512fd66debeff999daae9ae20af571c24e5d..49edaedb5720bfea0364f1c5de90f00fea8e0727 100644
--- a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
+++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
@@ -39,6 +39,7 @@ properties:
               - qcom,sc7280-cpu-bwmon
               - qcom,sc8280xp-cpu-bwmon
               - qcom,sdm845-cpu-bwmon
+              - qcom,seca-cpu-bwmon
               - qcom,sm6115-cpu-bwmon
               - qcom,sm6350-llcc-bwmon
               - qcom,sm8250-cpu-bwmon

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261211-seca-bwmon-6b5584fc3065

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

