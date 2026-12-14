Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232702;
	b=urpAeWBDQg12IT0bO62uczpt8dW5OJqv7iJKUbisN9dqEao4ldju2oOQUEpnhhN2/2xu
	 L8rWHD+GxOxhqnLjQrTcZ+yMAmtu3o5Sh4mtWPdj1SBhMrKDTw150fxikR/KKv4FQsWTQ
	 +4NHAE93waCQ3y1Aw4md26aVPncn04IHZ2O8vaBO9n4zUWAvLbwrJ85UQ51qbUzamucH3
	 2OWPgIrw6MD+jDzMAzbELwJzgiJvqd3C+u+7qevlcotNsEjyF0LmjrAfMc5ctKZi8QqXR
	 pYZ6x/XKDNhcZhvR5hMlcuOfWWdqht+8P3NlbNabK09UjxLfXSamyOSS9/ynQdS7Uvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vVg45lveuLGuvpwfCVEnh04bmYxDDIuSZeXgfkHTk40=;
	b=TaObC4WdIn5tmTFeovoT52WyupCOdZ65pCQ4+oP9T5qs49PHIxFbXJF2raTm8MAtM8W6
	 C2mVg4XW9Sytwm9RH5I6AMQdARlDBZqJDewfBj8cxmF67l0wh4QuSTfS2cA8+fynbq3lg
	 Nn0ktZFk4RJ99Cmm/nYB7OuVfELsBS0lA2Stjv7z49Bu2EcUR4Bf06SKqpSmsZv8CCAxB
	 +jaWmmJ43potqsdI5RzClVRomA26f8UrIfE2oYPZmXkarCO3ycI3M+BZ1wpEiHdfNlozp
	 ilinJt+r0IVrKqZRp1UMR9QkcILg6fgWx+vC3duUW8/4RVtI2iefRU/mD/DAZJCl5LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pQ/5TTA8";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ILONn4gd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F265C606A330
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F265C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pQ/5TTA8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ILONn4gd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fLGS2326926
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=vVg45lveuLGuvpwfCVEnh0
	4bmYxDDIuSZeXgfkHTk40=; b=pQ/5TTA8GKQFM5cXmfKztXs0+2DwIWTSE3uh9P
	4nkTqj3s4PbzCKPLigxXe8OFfSBxpsuZzWH6+C1icqCe9OFS7b1cf7lmqcJtqwx6
	jiiJwjPpcwoRBxTdWHvg2FA191Iwp6sHjmayr6dIE14wkL9+wqo/k+l20YOySQ+Z
	ZewK+khrL/2BWq3vwSv9EhFQB0gpL5RoZLmftBU0Ackrp4TnFI+38aHq/HfPR7OQ
	AtXdkXo7hFriYNcdnRXWgXQrYLDHV5nY6Wuk4sXr+WJNv5g0NdOsf+bV0ACU91R7
	9PwA+wHZ6blqXAArZIuCjHsNbLAIA4xO4O7D/c8NRfIjGSDw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrmu1b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:18:19 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so3822161eec.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797232699; x=1797837499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVg45lveuLGuvpwfCVEnh04bmYxDDIuSZeXgfkHTk40=;
        b=ILONn4gdxKvOISNOPuotthaNp/o48LIc3cUaViExAsDhtnUvCeqVnXmdSyO+iTOxCj
         MUz0q475zVMQp4zEvAx1uswGqMrI+A1MJYkbNLcGef+rnlD0rWF+qkh2FPwH1TqPxAtd
         fmOljHYQgQSCrqq+J+DZa/WeyqMbmKLVBOGGufjzRClp4FwCekaw3X+Xwb4bDd4MqueE
         SFseZZGRj7lRjfxqIbi+NWhxygpJJXpwT+baDZzHrsB+So27o3nOBZukTEDohS8Cr2w2
         SIpIwb/4Xe6mXtg7czwQifeQ2b2J+Qm0wFr4HU0h8FWRXzRabpqRKgOqK2CtoL9I5/m+
         1PZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232699; x=1797837499;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vVg45lveuLGuvpwfCVEnh04bmYxDDIuSZeXgfkHTk40=;
        b=GKRS8ky5KEbvOsdVDKzO1V7qpeHcxZaS4hl/3H2VRPtauzXe+etxOrxIZNgz87I8hx
         Vsfv1Uh0FwsnlKe7NIy/n+JJpS9RjLArF1cEw4KEfB8s5VmLSfMa2d2iNhce+sMd9dlC
         B+wWTqtsotPozTifE9vmwlRSzKyF/jio/pOFoFMLHbVsffunefrsOVGWBLIY+VCYnbXI
         LrFpQGkwo9m6eRO+3msEOBZ3/1jv1OVyJSXSr1jN3kpBeqoXdJeLTMqiSoB80lQWjZ/V
         TATLU4tkiENw/JRzavD/9CHU6C0L7TblA4thJQYFBgyQIAQ9tE1gG3VAt5vM4JLh6oGe
         zdFg==
X-Forwarded-Encrypted: i=1; AL+hErGPZ62gpGZzYK4WsBpEofwPEuQNyUH1u+4CxZqgaVrB23zLqiNkAh56n6+v9rxg41yNLlTDpdzbw2c5@vger.kernel.org
X-Gm-Message-State: AB4q+uFqk8ZV7xozPleob1cHQINGdRaLCBo8k/FqBHYYX2yYiR34ID5T
	ncG7BEJnLfjIC5SBNJVXGjgdsT9CugNcsWNntIit0OWLY1kMJ0JZjEiVQXN4MoDDYfgKKR8hePF
	pfPPUx90uPcIONRKmSosUfl+qgqJO/PosWcvv4cpOqi+xa4FPUZGNCF76vbBsiHZl
X-Gm-Gg: AZFdTZd64Qh2LCcdLL1vkbUhLU6zcIUY2+jr1YpZsxccsiBWnp1SmeilydBB5QTkCwl
	ho1qpmb4hEvNC7Cpx52+E0BKdF4+87dSXejtwIpT8oSv1iTfjkqRifDWV5fL7Sj1vVQJg3305hI
	JYTdvlu7obgisxfAaDxUlzL5oE5TtJN3LiQIMSsZeNDjJkPeMz11ljEVN5+xE3XjIFqzwZMPco8
	yOlyyBjlQmF6+zkH8H0wElVB3AGUVrgeLs3vdZutVjnrNFtT8WYj8fWaUfQx+d3ILepr3oYZ5o9
	XJDybTi8GEKw8w9V/saOcoYVVwLqLS15+pPtbDm8JPtyTCEbOv8cS7JAKEGRVjsJNLitof5KEMF
	PiZlKMRSFV7SdOAJMsPYcaYlXVKmSxlkar1C7T7KJGJOSQOioidS1BqxTWjZJhb7WAaH5NUqtSW
	q/wG0KxwnojrXx4IPkfVYGRAdRW4RxzEzRNsh6
X-Received: by 2002:a05:7301:fc0c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389f4879bfdmr5673251eec.6.1797232698776;
        Sun, 13 Dec 2026 23:18:18 -0800 (PST)
X-Received: by 2002:a05:7301:fc0c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389f4879bfdmr5673241eec.6.1797232698275;
        Sun, 13 Dec 2026 23:18:18 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm23461674eec.8.2026.12.13.23.18.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:18:17 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        yuanjie.yang@oss.qualcomm.com, tingwei.zhang@oss.qualcomm.com
Subject: [PATCH 0/2] arm64: qcom: hamoa-advantech-som-db5830: Enable eDP display
Date: Mon, 14 Dec 2026 15:17:05 +0800
Message-ID: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261130-hamoa_come_edp-75c538bf3b11
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX+jzph6i96LfO
 fnufmu/xEt8+uX8Y1gXtqCdITlRWPBXbsfOm0SHVQb8rrnOSenxJ4R9a+JEtuwHd4onsvhIh6Dd
 ziRa1fkteF8XHDNUg2sJ56I5yiNUhekeKlSxgMRy+J8uamH6gDP3ZFiUt0AYh8yRyYjvx4sec28
 1n5THYhRCWJ+T7qh4sOb9VvOjBnebrraWaSq3oZIVQsfrcK/zghyk3jXN1tpvymqvMb7CY6K6DY
 iCwRfQ5Hci8/x8UVW2rrYETIA1heDZLITDa5uM8O/jMuejGHz55yv0O3Fq7IpmcD9bOzLrW1JJA
 KwnXACP55lnFOETkVLr7uigMqckwnctA7Eneo4m+fL9ylNuff6h2Q/bWRn0fd4W8FwaEwWMYHwh
 htL+DE3hduNRr6L9wnvydaFFhf83KEr+DUWVNM5GsfAy6Ck+RXBLlT5272F5q/Ddr4iwJ+Ji8OL
 sGA5W0ylX5HPONfze+Q==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1f983b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=FArfFA5oTz9Mdx8rLAMA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: zsXZswJQopLZHdK187bslWtmEhGfplA3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX5Iymb+f0qFAz
 UtudLkmitQwZbQExx+DnYU4y393+dzHpqeK/WRN62nTm1B+fiDYyWv2+S+OGLWOC356LRJ//bRl
 uIY4bq66ihVKNWnHKSKg5aQf7a84kKM=
X-Proofpoint-ORIG-GUID: zsXZswJQopLZHdK187bslWtmEhGfplA3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140028

The Advantech SOM-6820 routes the SoC eDP0 controller (EDP0_TX0/TX1
only) to a Chrontel CH7513 eDP-to-LVDS bridge, which drives the LVDS
port of the COMe connector on the SOM-DB5830 carrier board.

Patch 1 adds the CH7513 panel ID to the list of known eDP panels, so
that it gets the generic delays instead of the conservative defaults.

Patch 2 enables the eDP0 controller and PHY, and adds the panel supply
regulator and the PWM backlight. The backlight uses the PMK8550 PWM
output, which the CH7513 passes through to the LVDS backlight control.

---
Yuanjie Yang (2):
      drm/panel-edp: Add Chrontel CH7513
      arm64: dts: qcom: hamoa-advantech-som-db5830: Enable eDP

 .../boot/dts/qcom/hamoa-advantech-som-db5830.dts   | 89 ++++++++++++++++++++++
 drivers/gpu/drm/panel/panel-edp.c                  |  1 +
 2 files changed, 90 insertions(+)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261130-hamoa_come_edp-75c538bf3b11

Best regards,
--  
Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
