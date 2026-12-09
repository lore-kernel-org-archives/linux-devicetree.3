Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851033;
	b=t9Bzhkoo5QcI0R8ENRb0nfwjU0Wp8/JwvcTlqfk2S8OQxZN+Jb/oy84tEkUdP4B7oog1
	 V/8uHpkFRBfg7hk5MawwgqlKvllyCT/nq5bEClTkJql55IKKC3pRoap4Nk2YL3hoPFA7S
	 z9e9BcPZNv5Fr1nkeDvap1ignLx6hj0VPFWYTDAgY/tLGXe/Y8BFSSYl8nm+ScH2cPX/7
	 ltTZisX+582zm3z+aVEJ2X64N0JBqNV0+EChoAIPh00zZe3p7jkNlP+h0/ZR+ZcpdwT4G
	 1+Yu2QnSeXvFcL96sVJaiy4TqPboybKWRrmOqy6Zon7dA2UB0XlG4j3urPTtoLDxY5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=HU88gUBeVW+wn5YSirxgRP4TBRX8DJ62mOyeiSAm03A=;
	b=evb/6cylV7tBYC7i1lTju3LowblmKFmyDGLpqIxmNndconCsrv57wjYD8wrkQ9Vcpuon
	 LCg/nVrY6eqh/l1pZLYtIKRHTrYwHIpETNcxz8yl6Xojzu5aMjbjpP2CCGgO+iyvaH1AY
	 /uQ4LNJ6/BT9IlgZnyk1ZKbtcV3So3lk0CfJ32HspY25i2hBWSx34yFkpQmFF3r6gQDn+
	 ywIYHeZfMKkUV/9JUhmXkHgudDwqJycA4ZuBzqPfTTTiBPhrQ3nQdJ/foq20vpH/3sozy
	 NprOsNXRAaITLa/4ch1zZ6tj9Tv2mtWWRdCZItK/L0TR6rPrqAV8k4hQaKiJODsQq/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8uStKTk;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2803606A325
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 21:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2803606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8uStKTk
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386b3524415so208899eec.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 13:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851032; x=1797455832; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HU88gUBeVW+wn5YSirxgRP4TBRX8DJ62mOyeiSAm03A=;
        b=V8uStKTk8rppcEjxDwrNuPoEHx90KMB6MlvWnE/7uvhmL99rojPWSH6cx8VjAXWV6a
         zdcliFXKb37EGZEAGvbEqhUtfZyIEtuMsV4JLAIlYviS/QkYfToeroRGq8Ro9nCLMnt+
         FYbt1gTCuDzfb+/OzXKEINuOaWrQok2W/Y/SFjHNNo9CSAo8r25PANZF/2pBfKO3vnhr
         pdwXpE8YXvJyL4nN390E+Vrfzh9uLzr2Q6z7KKnhXpbQ94h94aImz5I2uOSNzR3Y0AwL
         ZLVMzDIt8kdg7/QrPaFM80oIGLUoyMnEjS1TnZ5OwyeLRn+SuVz/9DOa19qmIpM6WyY1
         rStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851032; x=1797455832;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HU88gUBeVW+wn5YSirxgRP4TBRX8DJ62mOyeiSAm03A=;
        b=S2SaGbzUxcyBAD++muoKFomSGjKIcVxkBRuEIGC0rDP9X3x7POcxIXfX+aTEfr4ge6
         0sEMppqL5qACL1SZMkDVywwnN1UoQNjtNBx8wM6WcJoGeQGaSwwt9tMSUBGDfG2bjEES
         K96VHr9eIxMAiaeaLoRLfaG4ZcfPbYu9F5DN/yusS0MAtrTX6Lf+ysPPOZFF1hYKziFj
         q3jwfLIfktehrSHIVozJlzMzvWnxddNfK6H+Sy/NqmQEgP/svOhnaXIKvI0StfRJffvy
         +YoVf0oB21OKN7MZEhQKQODxNT+jTX599vfqocyQLbkWSOmEFtdzbSgDr1WDRPI2uAvC
         JphA==
X-Gm-Message-State: AB4q+uF/+3umD82cAqmUirJgmBRnmQcTWiUrFQ8J8Vc9PDsl3TYab2Zf
	KS7c3Jrlb4CW9j7FNSrMpb/tvt/59hKX9M+tKFwqKiyEypgcIIJz8gOP
X-Gm-Gg: AZFdTZdq8MR/rDsowUWrXH/NbHTM3uNVP1AI/CFwWMtRcELc6RO07ZCxSl7qGS4UpK+
	iyx4GSjIgqZvDIh+AH3TEdQ/55ssYQG086DIZPgRPErNVW5jQKQlxCcRirvRMePqvEbavVVOSHo
	BdZlzwRoqnp2Tcm0n7z/T096lCpuLLXhLMs8+DXMyQSEOaXwiQ5iSqhX1XeY77/reyNO87aDuit
	I8EAtqah6y/k0liWFdpV1RX+lilKPMRhWM8aV34Lgta78brsHXU33oDgTWq6Zf28ADvmjBv2UQM
	p86wsZ5RjtoL5Hpmmxup3mDtKBMqVs9Ak01MTx/JcnJeqVgeuRGstIpQfNdty8oUgeNTTc0lvMj
	Mnw5/JLzlBF6Xl500zBErGWQg+REaZZ76ssdWBUX+6P5APMxVemz18JzHM0TBkYM4oV9Ff00FlF
	lLtHe3J/HMf1aeCtbjehCJUnaY/J9VJQyhHUArT1ofIORqdy93bqkzwFh0K9QRGnaS8Zg1LoJs+
	CSmqvCVhFcOPZU+gDyZj2Jl7zcAA2ITep7HDSEcNyds1eZQUc1lZPOuKqLg6pgeZV3Ek2miIR8J
	fsufQBIW2AzBWk0LjqyfSIgJTMF+KxTFAwjZbv8abA==
X-Received: by 2002:a05:693c:88c4:20b0:381:6297:8f99 with SMTP id 5a478bee46e88-389bcc30bc6mr4854248eec.2.1796851031778;
        Wed, 09 Dec 2026 13:17:11 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:17:11 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:13 +0530
Subject: [PATCH v2 6/8] ARM: dts: ti: omap: am335x: add board compatibles
 for nano and pdu001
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
Message-Id: <20261210-ti-omap-dts-fix-v2-6-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=1356;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=i8VojoSxL2qf9hPVcdW5wLHn4pKr+zMXUbh66VgA7l8=;
 b=yc5paXhyezHT8xo898MKhUcZQX4XMwMg9mr8qU7tEiGv2V8tIStWM6TU0oD5/H7RIVhHsST7L
 TX3tlttI8veC9exbPQxM9XSw75q1nUeRHyCNwdxZ0vXmH7NsuY4/3mw
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

am335x-nano.dts (Newflow NanoBone) and am335x-pdu001.dts (EETS PDU001)
only list the SoC compatible "ti,am33xx", so the root compatible does
not identify the board Add board specific "newflow,am335x-nanobone" for
the Newflow NanoBone and "eets,pdu001" for the EETS PDU001.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 arch/arm/boot/dts/ti/omap/am335x-nano.dts   | 2 +-
 arch/arm/boot/dts/ti/omap/am335x-pdu001.dts | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/ti/omap/am335x-nano.dts b/arch/arm/boot/dts/ti/omap/am335x-nano.dts
index d51cdd6e1ab40..40e60e0abaa87 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-nano.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-nano.dts
@@ -8,7 +8,7 @@
 
 / {
 	model = "Newflow AM335x NanoBone";
-	compatible = "ti,am33xx";
+	compatible = "newflow,am335x-nanobone", "ti,am33xx";
 
 	cpus {
 		cpu@0 {
diff --git a/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts b/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
index 9f611debc2090..c36e1b7922c9c 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
@@ -18,7 +18,7 @@
 
 / {
 	model = "EETS,PDU001";
-	compatible = "ti,am33xx";
+	compatible = "eets,pdu001", "ti,am33xx";
 
 	chosen {
 		stdout-path = "serial3:115200n8";

-- 
2.56.1

