Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415827;
	b=W/RRRfWRa8/Xi/10DLgJnshZo2ZxJFKW5X7H7IXwNkAKbFa27bQqKLv8C9CCvk5OfOEl
	 vV3uxKK3UnaeV04QTsPZC91SxNVRjI4UjsJSV9klcgsqwK1LrmZ/EiDMcPDnAt5QTPCEg
	 TZ6a+ucsuz/66zwV5hV+X6hQ8y3Tv+2qlGmECgHsCiyLsWvkA1RjotTcp2+KRhbsBM6R0
	 4wj26V48DFNUKiDlpZ/Vno3AcbaNckUMJU2hY1wSMrqZmN7RmMPMT5dlaBZRHMDqzgwq9
	 UH9d1t17Zuxz3RltrV7qKa8qGDxxo5QIFc+kcHwghHXJhkyW/O2gRe15E29L1YtKd9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o+7frq3YTeco5ndla6TBwTy5OyrgPno+u5rojh8eNwk=;
	b=F+jyg1fKCANo+uN0MeB2h8XWq/Ka36aKouFoT8V78Z6lyIMQ0Bum71YmVoEKuvjYCwh8
	 OLSNyja5ovI6/WWEVj/Kz4sTTieBI4/rZdynqfdf2JpKFaVcS2eIf8ghD4r0m0wTjx7/C
	 WsHYD/KzihX/tBC50DFVG6b9s3k/L8lO+oSaFTE3r0py/bDDAQOGeBJt1/k/GzW09bx5H
	 NO7+hILdL/OC1/TRVJki5AM46kojOslvHzW8YspitbHNJV67iLDfktjd6O8/RXEzi1Ea3
	 B2NbBW7FkZWbP0FkpooAI4+Yn4eQSOrOsksJNEn4YRIVXq9xweg//EL9KaA/oy0TX/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzbot7l3;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA78F606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 20:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA78F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzbot7l3
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf36e63so1831631eec.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 12:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796415826; x=1797020626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o+7frq3YTeco5ndla6TBwTy5OyrgPno+u5rojh8eNwk=;
        b=dzbot7l39lrMRkxFGPzOsT3YtaS06Mhb2a/xdy4MDPGBuBft/2/JgiPEU0jNSsDjnJ
         iJ/zbTnVMx7lxQsqDDxxD6M+EU6g1AcAThmnqTII+uLXOlJTnlvw8bkvwe6ifWOo9xnJ
         Q9qr4oLlN7khauKhzE+kpsgj/Eatvg1r84NUbHiBHRD6M8WK4sVeEzWb47ciou5Ck3qU
         VcGrzA0HqL3n9zGIeUmnpFvDI3yn+pmRsYzhmNzgNveRqY0P1re0WlAUmOsAHd5vN4NB
         BGeYYVOhfqs6i+GlCXPHzkCo2ggWSRjfGiERIF0KXLgcTkz9YQ9BNugaaqnAqM1RfjJR
         Q/dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415826; x=1797020626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o+7frq3YTeco5ndla6TBwTy5OyrgPno+u5rojh8eNwk=;
        b=Id6M3+j9lwjkEgXonV1OQcltmStGh9P8+NyIhEhePi6ajz8Y+gWWKNs+/Ph1yqs6FD
         C+HvB3vyLZkXaMxMWMd0GgFUw4UfudNDQKbk74ROaqss4QSEdwHT7R9HJbNwj8vq/AUy
         kLVfpe0W1csbkehbfvDuYekJ2AJ8ZU/w099K0JhLum8R8MchlXLUXzcWCFL171rqZVQi
         PUyjhHZC21Ie8pL97Gcli+lXoXvMYLQ7wGvZF8Jk+yX+FLj7rZd2Hun+Ct25IuyQZr4q
         C7f6B40aB0Cr5e9NnKoZLh+EXd7SUWRvqdRXqX305B50sVHg+/geICNxGAf4j3YZ5mVV
         RaAg==
X-Forwarded-Encrypted: i=1; AL+hErEb7TErFEl+eUl9sZ+lgJrMAyWJZQ3F9S/0F3qmW2bpqvWno4npouqtvO9xx8/AHhstJJ33AVacI4lK@vger.kernel.org
X-Gm-Message-State: AB4q+uHVl7WMTYrOnBjdc0V2CAfVRmxS98IJkH85NAqZ5COr/f5drTEI
	TkUs166Y8NJUPaa3375pJFP80VaCNa/r9An5uwJhfzt9xSjRRUgZroKu1z9ojtkU
X-Gm-Gg: AZFdTZcxacw6YZ45C/erAKlOqMFj6uV0O8jyxpPbkXyTLTSOO8UcTOLXPADtik0HziS
	w0khV9pHq2vRsxjeDjOyGnYG9xH3lbOcUAN5ubL/sE7dXnsRrNf6qmSC7FRTfb0JuoOr7/MQmbH
	exWDk2yaJrH92Y+Q7xLJoAFQ+P+QW8tVGY1AYOiVjhCcKeGCMba47q2VucVd+92UvOdbU9HFZKY
	0PGH8dJyifYY2EGp1HtxqhPZWrM1NIK4czJP6FWBxJfJy0LtSbp5wkov+1bVmiFJ0+FkrFnISOY
	SOpdyNSKM0JeL1FFPHJjYO08AJdaott9DLNsE+vVNcG42yka301mt5A+cJYtGPL5AYJ2UbvpjdJ
	qbidPRMr1mgfDjsTeKSi+7bZkHdr5tQM8smqTRzqm9Q15Ss+AWx89UtN13bGZ0STc2pQrUoexxn
	eY55yfLEeyMzx0tRcQUC0TjJorYgPng0INYxpvefUTUwvwJsFEwh3ToFjdOLj9rDdpkcTcq/AHs
	Prw8RXqiEk0muCJGsnN1KiBumFh/UKief23ip2PzBXWyI5ZtOYpoiwwwTbNDQt7Eht+40J0scri
	VI1Q1q08VPU7dteIK3KJPnyvRt71V3N7g/tx
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr3754582eec.22.1796415825543;
        Fri, 04 Dec 2026 12:23:45 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:8509:32cb:87b:3644:198f:9c15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm11037749eec.25.2026.12.04.12.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:23:44 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	leo.yan@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] arm64: dts: qcom: kaanapali: Mark the DCC TPDM as failed
Date: Sat,  5 Dec 2026 05:23:41 +0900
Message-ID: <20261204202341.1456-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
CoreSight ID registers of the DCC TPDM at 0x10003000 hangs the bus. The
AMBA bus reads them to match a driver, so the boot stops there and the
watchdog resets the board. Older firmware on the same device allows the
read and returns 0x001f0e04.

Set status = "fail", as shikra.dtsi does for its DCC TPDM, so no AMBA
device is created for it. Boards whose firmware allows the access can
set it to "okay".

Fixes: f73959d86c15 ("arm64: dts: qcom: kaanapali: add coresight nodes")
Suggested-by: OnickerMeow <277483795+OnickerMeow@users.noreply.github.com>
Link: https://github.com/joonhoekim/tb323fu-linux/issues/9
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
Changes in v2:
- Mark the node as failed instead of setting arm,primecell-periphid to
  0x000f0e00, the ID that commit c8ea5f41b421 keeps out of the TPDM
  match (Sashiko)
- Drop the dt-bindings patch, no longer needed
- Link to v1: https://lore.kernel.org/all/20261203145953.1889-1-26rote@gmail.com/

 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bfb..aa42f236a6926 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4768,6 +4768,8 @@ tpdm@10003000 {
 
 			qcom,cmb-element-bits = <32>;
 
+			status = "fail";
+
 			out-ports {
 				port {
 					tpdm_dcc_out: endpoint {

base-commit: 799dd936553182df5770dde7f38d94c8337df75a
-- 
2.53.0

