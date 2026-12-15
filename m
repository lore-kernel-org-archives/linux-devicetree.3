Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331034;
	b=YH9SuCTlKWMkX9/zzjy57BmB1svGId8KaD7OaT9vnrZ9bFf686nOf5uVgQWYgWicl7we
	 M7IqMbXK6UX+paXNi7jsV6Uga8OyEz5N4etM+jwvZ4WAUSUZC+6cDKmSgYXHxCuzLAijF
	 JS9JtdXoBkI3fhyIt2x8B8P0WFnmuZPMVeYo9k23ehepRk85LefDe1BelYusV63OY7TqR
	 6QoUCkB0PHuwHsGKfJ8l9GAAuOzqJYKVhkBFxLLvCcJjQmoAsghwpw9y4nnZmX4oJvS+g
	 EJtpLxObWqfmlgjTgVpdZrVLcmoSoTZfpemfdZZ48YhXSZxWbTNeS15cAjwuyt0UdTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331034;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=quT+F+mXCXCrehoV+q6Que+4Ob5efFHzNWMtkokhnwk=;
	b=fp2M4dzMwj7QGgXUUGH3ufedPyV9DnmvM9Vg5iBueGtjwJHtqo2ydfP5FuGyvUlAxnI0
	 NhweNrWnv1Q70FUSYwv4uNg1EqwWlvQpHMPJHBALkb51M9IwtWqFNwtVF6v5/BW6V9xUr
	 RfldLH5WFNEBgy6705U2JsOQxgXYa4BIPQ59hlCiFkH5ZDEqcn8Xmo/VOcmZ/93QkoEgW
	 lIpkexjpCtRurbNvlQIBiCYKEb+laamD57B505NNkQTtEVKtTK3bI+GuWLytHTAiiAcop
	 gvjZqfAo4tHIDtL8Fr33/+eFKHm1uUsztX6dt2kifI1Gp4swHSN/W187LL4lEl7Ebqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJeE5VJF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKmufYOn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132AB606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 132AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJeE5VJF;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKmufYOn
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA6s9H144710
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:37:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	quT+F+mXCXCrehoV+q6Que+4Ob5efFHzNWMtkokhnwk=; b=WJeE5VJF2HhpegzD
	66dllz5zth8asQz0Sab/oiZ9TuiwZrXs4NtiIvlaDOmY9X4wY3blSbazpcka7o4d
	BdqhtM0/OK8l382Dc8bKgxLpcDHo99B69q6lLZKvOEaIUpaHef6zBEEiTUsDNvwu
	9wbYu0cZDxeI9GBlnyXif2VaJ+S2HCqCegqo71d+W7IIJG1hd1zWcRInnmiMp/qV
	htE9wcu4coRC74CYMPiG94ncJ9Rd8EejPVB6i4MPZirnTYCFlJ5mIobgOh6pMlpB
	WAi20903DUiqCErsuhPt4uU4mxEr+RhOX3Ad2RExLIfNUMciBFU0/Rf1/Sok4Hx/
	UaF9MQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhcw2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:37:12 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5383d650f2dso9228651cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331032; x=1797935832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=quT+F+mXCXCrehoV+q6Que+4Ob5efFHzNWMtkokhnwk=;
        b=WKmufYOndyWz4zhLe+IC4+22Z3Si+/itYU5IS6nKqQkA6/LtjT1Fx/M/KsQxYRePQV
         69VKRmBQ3WDGgmgjOM/Ys5CtcGvZNGTMZ2bvsHJRLyptLd6ZeYt1Sw1uYPkM8WqkaMCX
         RBAGxy34IlnnmdTXN30amIeeOWDL4NYaMqOQuyucsYhodaE8I61RSA5cMyEjPMluhVLN
         /ULp/pcQhbIr4hpoUR0CX+NUdwMVbQPcQTJ+xdrlouwAANOoShd0v1P3qhSs1pXitf9B
         9xIVvVOGWBpSiVovynSoE3skGBxwXfDSWMOc082GC74Z20eYbREytReByrrKLq7bLnSs
         LBNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331032; x=1797935832;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quT+F+mXCXCrehoV+q6Que+4Ob5efFHzNWMtkokhnwk=;
        b=HRXceNFytcE+0P9IqZBGC8AA9LQnZ7TfqFYAhS92a6pYONmB+u/zEO+0adUjg0HX5t
         RrhDm0/FxV5VNS85hKh+27cZ+DUfq2ov4b+QSFfD7/YvWUrzTLOeo3yVV5B5mikt/c0F
         EyN8FlAhbU3T4y2sgTRSoPNt46pT+plYGHEn/Uy2AQt8pYSqEHiYx9FifqqmgIf/ffU/
         qP98dh1yLvQbeJXj3boDzmqZ8f1mY7z04ltPZPk2cDXHe0JJpLngWl48ceRce4uKzc1s
         hr2mWN6pL71ZqxelOEy1S+McQoLQ+cjWa8jCsFS9owNCWhE5LRUMysS2ZhifDoEpdP6Z
         nCkA==
X-Forwarded-Encrypted: i=1; AL+hErGsJdXhqW83IbKEvTlVwSTle2MVpYp6IVV/gWIFEK2yBwqcAJnJClKmJztEwrUdPkysSDx0WEx6fJ/W@vger.kernel.org
X-Gm-Message-State: APuU4Z9utFsB+r+aYNd9Tt6dDOVRywuPH2yQWvQOeDG4Jyjjs/qRhGNe
	xo6uEHYL3EEX4DjyuXB3pCqK9whuv4t779KRbTnONy291viddyGf2sR6o/ySTmDOIsOS2i2z5UP
	0GUh42HPkhUvgsTh39vxBMtgWRWL+WyIRjQl2he5NNXEMo3ISjld+Ir6uFm5WlCkOjeb2YsXLkO
	E=
X-Gm-Gg: AZFdTZdnBzIGxjiDJ/1huYWbCHz1+PgPVOCBFIRu5qdk5/RT129JJluxqLRv0NomV9p
	NFmvfV6jTMgRLBoO8zxdCyGgN4aLN9FYReXGHsiYlRhzJx/E5ccC5jkt9BJf2Xbx1No/IfU3FLo
	t9S2VW7zzX6lNO+IKJad8vls1YahbZ5tkxJ6bVXvBUhjJY5WH+Q5E2uWNgtKvHYex6N6WDY/6uS
	v3oveXYWos9sEv5NaeU6EVz75aqIPt1N//2yZEeBwJVpukLtG1CVZ95DgDib0LcTLnnl8fAxci9
	s9AIPpF5xDeLVj3Fw8Z8DdDVhEGnLNOPhLUWiS+5WCbcG5GiuO1m/dqWSKzLDhjHpUZKNhqT1+M
	plRLwKaUJFZcwp6aYcdMoiAZHxze5b8Bx1Kq545NAeL6awOGcj+FYuZ2/UnSZM4I8X+Ey5jsi3z
	hz59dnva6iic+MOOtDvg8kJUBj
X-Received: by 2002:a05:622a:1386:b0:55f:62f7:6260 with SMTP id d75a77b69052e-55f62f76539mr117165071cf.66.1797331032101;
        Tue, 15 Dec 2026 02:37:12 -0800 (PST)
X-Received: by 2002:a05:622a:1386:b0:55f:62f7:6260 with SMTP id d75a77b69052e-55f62f76539mr117164881cf.66.1797331031669;
        Tue, 15 Dec 2026 02:37:11 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd80c025c0sm68346275e9.3.2026.12.15.02.37.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 02:37:10 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: linux-kernel@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
        devicetree@vger.kernel.org, linux-mips@vger.kernel.org,
        Paul Burton <paulburton@kernel.org>,
        =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 1/2] MIPS: malta: Fix LCD register offset
Date: Tue, 15 Dec 2026 11:35:42 +0100
Message-ID: <20261215103543.26650-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215103543.26650-1-philmd@oss.qualcomm.com>
References: <20261215103543.26650-1-philmd@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: kAwu6UmGxHg2-qIVNGg4aLhhSBRbDSD8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXxqWRybfHfgm3
 WIys6FqppoznsNaz8qLbMqSVVvXPmVKR+1R4iec6KFXSo2a1UwaZ5P3fpkBHke/9zn3sQ0uC3qp
 kOHYWF0lbbkZcT6h/OC5oACwRgRwSqZjBcEOOl65zEJEP2IPA9JpiDG2iaSI1+jrO+bXthMqMM3
 ZgvwcUJXyw34RZi3o5F6k9hwFfI51aqdhp/2pW3UDPuCvNuPz2sX+xTwogyvs/qN4hFVkp1Qzd3
 qtruc3Kfc5lxKHIe4usT1XNmPyfYuWykBqjhwCSRJPbu8kRWpiU6U1wK3GvAtVZbYZljxWm8K4n
 iSjTpq13t1PuiCD27PPncf70ymtoZnYXEBEUokJckMH1IEgGX+04OvmyipmBtds2vWg70ltcJJY
 IEEVkiCVBg7whecmFffFiVtQi3fo57K7Msx3BAwCtH22fINwftv7p9kErk1ja9EH5nlo2eZPnu4
 30+URogTrf9GNBOQGFQ==
X-Proofpoint-ORIG-GUID: kAwu6UmGxHg2-qIVNGg4aLhhSBRbDSD8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX7eNUv0StAFm0
 dHV582YGr3Fmr2x4ktP1RRVbStGdYJ27VrD8JmLsNX/kXAaipJYf7gv2V0Juh6cJw44+QD83mik
 P5KPbMues+QyHzFVCAyDYkWI0oK1ADc=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b211858 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=XsslUqYzxfv69ktq5JYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1011 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150042

img-ascii-lcd writes character i at offset + i * 8.
The DTS offset 0x410 is the ASCIIWORD register, which
displays the written word in hex. The first character
went there and characters 1-7 to ASCIIPOS0-6, shifted
one position left. ASCIIPOS7 was never written.

Use 0x418 (ASCIIPOS0), as the display code removed by
commit 0b0037490f37 did. See section 4.1.5 "Displays"
of the Malta User's Manual (MD00048, revision 01.05).

Fixes: 0b0037490f37 ("MIPS: malta: Use img-ascii-lcd driver for LCD display")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 arch/mips/boot/dts/mti/malta.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/boot/dts/mti/malta.dts b/arch/mips/boot/dts/mti/malta.dts
index f03279b1cde7..23aa531da465 100644
--- a/arch/mips/boot/dts/mti/malta.dts
+++ b/arch/mips/boot/dts/mti/malta.dts
@@ -89,7 +89,7 @@ fpga_regs: system-controller@1f000000 {
 
 		lcd@410 {
 			compatible = "mti,malta-lcd";
-			offset = <0x410>;
+			offset = <0x418>;
 		};
 
 		reboot {
-- 
2.55.0

