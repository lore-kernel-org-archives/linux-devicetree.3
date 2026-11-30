Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039203;
	b=n6XzyUZuH5hxqmSjSZ+lTUByj9ehTCqQ5oLDsG7kduVcmqnCR67EjRXNGXxxrx2qk+Cw
	 MjXyRO33bWgcbmg6hYLB8fwo7eKGQ3Lxt6lyHv62shKO4cs/zmxJq2cW3t0+pV6SkTIAp
	 d7IkrXsyo6G4SIR87KaVsZSlivA5UdLw5RTKRZoqMvfAmFJawPsdZdo4zXzgoqEAeJtcA
	 T+Xu2CigeM65IhjMHY04TzpqheWap1kZW2JcvmH6hc6sxGVSwbvnVHxvNHtlZak9T7vVx
	 /+yuPkFIU0NSAq4a+5wJa0zqnuE2PZSTERnC2lE+e3j3nheZ9vE1swrGiZCnzBSH4+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ypSnuInYkx7nTSiihLmwDWDZwzKhCCpcypbPNPXVVME=;
	b=IXrRRTLbzJ33Kn16JRpdHVfIGr9ifiYA3/RihwQ9Dqa553J65Rj/SC41sfyDlDirbpnY
	 WlXmuFeuWUiPRxPiY4gnzPsik9Pmcf3dRqz7lXJbkxh7B7yY5nED4v/iEA1FaagGVJgRj
	 pUolbOlp4+LuSt2niXbA1Nu3JSnYISdCZDv3yIYptdifr+Jo/eouwSmm3kSF8LaJxo6IK
	 /oBqjmlEFZgEkmd+XI70yQdpj1QXM2B/LxwfTLVq1KAwIEHnn9vAwX0FhEyv9bMj6V3sr
	 GPWMKL/fZDN1MSbbI3KEiSSOP8egMafkyCBHgySRIndgMpBGk/fp63EZPUIThl9L/rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLuPcDyd;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3702A606A335
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3702A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLuPcDyd
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso770327f8f.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039201; x=1796644001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ypSnuInYkx7nTSiihLmwDWDZwzKhCCpcypbPNPXVVME=;
        b=QLuPcDydE35WO3xPIVEfPZnC7XgfQs4n97YJaIx0YJIU43edt1a6pOzKrmd1l1aFsJ
         co5K13Y0jJAOA5V7jgxttSqgrbTV+AzjF0SCx4oEsjlpNhsQyl0hcvRK131mv4vFop2t
         q2xZNU7knGj3Lpzt415+DBLN6x1MdGePRDyI8kTqRuhyyBTGXzueM3ntrNH1vBkCIqyo
         dIjaBMGdkVEcrM6i15/HtEMiXMUjiE/mPoVXflz2ghtQ9K2X8dwA7t0jetev4rqq+Sep
         93I3izSGjeHeIJRmHDP08f/977YdqhyzogoK4TNo9KLhykzylltNqKkcnLuImcZUYd8I
         1qtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039201; x=1796644001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ypSnuInYkx7nTSiihLmwDWDZwzKhCCpcypbPNPXVVME=;
        b=SYuu9yqfKj4Q8tuwGc8keXJNRCF+3N4O2iMyTxL5VEcaWmRfpqLGI6nhTFADSZ5VDe
         HzZ774kKdZ7DySSptHkcmTr97kjkr7PZhK/iL0lD7buU8IU/zXpSfJCt4IRsrSTrTjDM
         bTW+2NptiB+oDRzTnjt4QY1R4PsG1B7wz+GAv0AUDAf4TPLSf58LJQss0YAmMBte/WEG
         kgnR75hvno48r16sOWYK3TarO6g1nZpD3UHa02JlnytrTOGkpIrYwXis7yqGpaEUxMAu
         jSb1mViFyXJ171jqRnB/Xx32nd47fWEz6GLOpUVzI5N+QujotLWdWfl34LVoFmleBvix
         Ba/g==
X-Forwarded-Encrypted: i=1; AL+hErFY2zOcRZPcuB170Ehx+pPtL2R4PQA2Moyxdz9HjTJH0dGvj8b0WaedyRdSj1FTw8B1eliNsSMhVaWX@vger.kernel.org
X-Gm-Message-State: APuU4Z+i4RtshNdkNAtStDgxtxZlKkfKpCF9TFw9PU8lA1+5x/3owL7E
	Qmv9pRvrw+jiz4s1UwXzPcDkV1f52eCfmtkZMB0GoUls1IAcif+LTs23
X-Gm-Gg: AZFdTZdhLMcdVW/SpfPGO/Yg8WhfitwTJimv1hAplK9+m86kEG2H4070LqF8ZAp0Ohr
	QzhUo9ZaqxADreA++NlR3X16w+x35MbXrHAHsC4WXgKbbmUfnuQ4H/LajURa0xpysTO/dUSXBza
	KyNxq2GJ1g+cfPpH3eJWMqUJNjkQElE9Zq9e+2fPE7NdnSb3tf+x8QszUuU+a3tAJglJmRPRV3z
	KaQA6IDV01+lVO5M4KPvFgFbEwE+Gt6W1ZfYhVY9PWmh8Yaci5cUV3pnfKE5doyZ7QD1Ee8Rd4S
	hedf9CA9jAV1QPzxvJvZdyE0UaK/hM+MAp3ss3fwQkIBnXalMvyqmpXKwDO72SpJZG9mm76ZL6U
	kDA++Y8ligDgfBRNL/Tgqpm4f5kURDQizOs7zMdRyhk7SmbVSI1YNG0sH+gXhLVoSly1Z8PCmTZ
	MBuO219ySy/sxejg/aocm3cwwKNNBVktLGYnbOrd3wuAjuhDzlq+QU2OqE3eAQwxTQZcagW2muy
	eGKs8KU7OnY26FwADFnjMbLoMVkH5QXVRdPCJtVUoA7GshJSS6WZQnPjZsNIZP2tVAwnMYtcIlm
	1ZZOCzu2WqimL/t5Djy6QBciEeRVuGDfbIIvxfh8T7k17iDju1EHWrwe2ptyoU3HuWiOsKqhQMM
	vc2uPCKM193iPqXuqaeyREL9rZ10g6afEbwwbcDYxCsx+Kip/sCe+Kulw70ENxAH+DaSVtzWUBg
	==
X-Received: by 2002:a05:6000:4705:b0:48f:c4fb:6bb6 with SMTP id ffacd0b85a97d-4abb400bb83mr63705255f8f.12.1796039201548;
        Mon, 30 Nov 2026 03:46:41 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:92f4:b3d7:efee:dbff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35093838f8f.12.2026.11.30.03.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:46:40 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH v2 1/6] arm64: dts: renesas: r9a09g047: Drop GBETH filter properties
Date: Mon, 30 Nov 2026 11:46:30 +0000
Message-ID: <20261130114635.2828952-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The GBETH nodes on RZ/G3E specify 'snps,perfect-filter-entries = <128>',
but the IP provides only 32 perfect filter entries.

Both 'snps,perfect-filter-entries' and 'snps,multicast-filter-bins' are
discoverable from the MAC hardware feature registers. The stmmac driver
does not parse these properties for "snps,dwmac-5.20", and derives the
number of perfect filter entries and hash table bins from the hardware
feature registers instead.

Drop both properties instead of correcting the value. There is no
functional change for Linux.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - No changes
v1: https://lore.kernel.org/all/20261125121448.180847-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a09g047.dtsi | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g047.dtsi b/arch/arm64/boot/dts/renesas/r9a09g047.dtsi
index 737bf1c60451..fdedcfce8e9e 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g047.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g047.dtsi
@@ -1987,8 +1987,6 @@ eth0: ethernet@15c30000 {
 					  "tx-queue-2", "tx-queue-3";
 			resets = <&cpg 0xb0>;
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <128>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,mixed-burst;
@@ -2092,8 +2090,6 @@ eth1: ethernet@15c40000 {
 					  "tx-queue-2", "tx-queue-3";
 			resets = <&cpg 0xb1>;
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <128>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,mixed-burst;
-- 
2.56.1

