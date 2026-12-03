Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269032;
	b=UiiF4baMKnEpBfmrNUvy2vcsm/18bxO2/Pe64ZQ36bEN2hoR5fdj/RYhraV2QNxy6OaV
	 tv9kiVA2N0rxwAEH5ktD/res4uY8jsEha6ADUdEDAYatGIVZ2CAykHaS7UQCZwkwRlztX
	 ss9NTZQFbNNijKrcOnk74FVdciQSWDEOtOhbOyEb/e21SXGhJHhyMcyP8cKB2liwgfzSd
	 JLIac4wlfy9GXxIrzFoL4JZi8ytv1LCW5c8uaO9kHOPwd078glzRQU9ZVLdoNrK3kZvQb
	 7FjnYrzMaynEsWoRAD4nfrmKdf2LMy5KfDpWFuI20BJtF/f2p72YyB0lP6vK+VWUBEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=+SIcSqKr+wvlPB8omZ9E3xiCbKuZhaNV1LzzqcdqZTo=;
	b=YaVBR48c/YzthMVdIvoZ8TUZ/SzYxfz87XOAU7xq20E1qXkK0tTADPkhnVovNKDJCutf
	 YGA7BSd/OK1LgVAGNsFizJNegPopzVPnNdYXTvgMzWBdSzJxsd0wnIqx5m3/1IfcdMJVk
	 3oJsnqCDWq5UFQkLUr/93wZ4rWQ4ttoSUEAvgCny4qjhpOGMBTq6PqLWe6YwgVdsNcbzS
	 03UsyKLAnQ1DgWgFDro50mRa2Ploxsulp8RJuy4hLXJeOaDBiMdT/q0jgiVwiwwZWKlDy
	 /eHeAwJr2KKHsnUVD+P1aKPcGMOLu9q5N7+YTipIrL7Tf1LdBY0WNf6wSinNZmy/D0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0OVqeXI;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401CC606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 03:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 401CC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0OVqeXI
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a05b210703so6566402b3a.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 19:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269031; x=1796873831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+SIcSqKr+wvlPB8omZ9E3xiCbKuZhaNV1LzzqcdqZTo=;
        b=S0OVqeXIRGQw1MEzIeonTXHHxAVZErP01u7upLrtJrcqfATf23j2H70QTsTbls1AjA
         4Mx887rdLed9vNXHajpwB92F/llQkCOLJqY0rc4W/Cn3h5zlloCObawseffmi7o+qB9M
         VIa5QaW7s69CHXAGqyzNul83T9jjDV/vrGYqkXaWupCge4iXryb3DyAkU7o7wzGV9rlp
         EMWrUE/yGr9VnmjJncSC8LyRazl3AlrtCU6VX5j/rF/CUvY1O47EGgIgQt2IFKTG34FF
         iLX119ungTrLLc7C/ij+TExV6vJe5t77GWfctVqTpIuOy41a8cBj8G8pplTEkWtVGYTC
         J1vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269031; x=1796873831;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+SIcSqKr+wvlPB8omZ9E3xiCbKuZhaNV1LzzqcdqZTo=;
        b=vpbC47fwdDUtWb959kUaMA5DM0zfPn/fg0tlTu4tL/g96Dq4FWwn4BLPj67ewFg/dD
         /hxKxONCBFzV24jwvtUL+TWdJ4WrQDz5RMA5VpwpiPdsS51hiJMZs2Dut3QhPxtnF2b5
         lHw0laRTLa62ZCbsCCffLzigBgOchTMSDEHfWzG8Qqnq+Mg1ATygNV2iwO2yau/LyYLC
         eU3mKxLM6W0ulss/4FWa6Nv0rP6MkB1MujweKC1zsHo8KR9+Jd4eftPub0+EE2/mdlqx
         OTNY/PEtvG8rqUNivn+nOLNWyZx93PDJXJSY9YDo152IlGCc14lixHjKS0q462ZVW1/z
         LjYw==
X-Forwarded-Encrypted: i=1; AL+hErExmkstF35fzBddwG6g8D6QKgPOu7XdDuUUOPQoI+dwFwiqrIPwW7lnpiRSsYRT4tVoHSWa+7kbgUgX@vger.kernel.org
X-Gm-Message-State: APuU4Z9LfF6ixKDs6TEU4vRrhRG1MmiG3dWn6cYBkJffb7py7Fs02lZD
	7Ls7AGnUO6d9RPZiQqkGeaZG51Q7Xk6bUXmgjCcPqJkIlcp7NpvWa0v+
X-Gm-Gg: AZFdTZcW8/0uW8Zi9p2JSbb+zZtWLwbNWqLeT2VLT/BW7+PGu3yRdF+DC2rtmUSAlXb
	TRepSCvEGj4FlH9xqSOZBpIzGYb3t2yzAOc0+3nJEFcHffVMGQiF5fCjIgcyoA5t6d6xUCqkKQq
	5LzfoC3oRIqZ5v471dJuPt1RZuLhlLXe90RXJP6B4hTVAj1j1s8c9lRiytQt9kNoNq7jQ1tCtCV
	379nsR37nrsu6cqSgt1Ycw3yz+4GV7qz9Y39Fjyrg3tDVt6uPZCl7z58jrsplG4iToo97L+Mq/z
	wsNcirBiLYeF8e/yjQ6mYGFJZPZK/D/Nl0XNKRCHAEc7rxykzDpyCmT7KfMZJItI+au1mce/zOi
	A5VYFrJg3ZrCx1CQNlAWSHJtPxIKGx5fD7YdSgmATGQ3UUmdZ4rdc65Qb7YCutOq51PLmxTFniU
	ElaVCpvG/zLiJRpLH1M/EwTq3KohXe2U4Mu9NFThpcYtGAgSIXFAdr1RglWJZg6LvkhEj6olIH2
	rBEQgOomB4FOaLEA63oPGBxmf1a6gAUIF9FZFTA/SiCpgXAOgY3rszFFiZZcOkE2xZqG5AkGz2d
	jLRO3tSBhiTnrm4qs/OE6s4fktOZUD3XCRpOZcu4xkBF
X-Received: by 2002:a05:6a21:798c:b0:3eb:4f29:e4b0 with SMTP id adf61e73a8af0-4014c2573demr38704017637.62.1796269031508;
        Wed, 02 Dec 2026 19:37:11 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:37:11 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Michael Opdenacker <michael.opdenacker@rootcommit.com>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Chukun Pan <amadeus@jmu.edu.cn>,
	Anand Moon <linux.amoon@gmail.com>,
	Andre Heider <a.heider@gmail.com>,
	Rob Herring <robh@kernel.org>
Cc: Zixian Zeng <sycamoremoon376@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: [PATCH v2 4/4] riscv: dts: spacemit: k1-orangepi-rv2: fix EEPROM page size
Date: Thu,  3 Dec 2026 11:36:22 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-4-4e62be7bf32a@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
References: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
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
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=893; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=tjtjsucEF24NF9fTrOvQJwhIQJHoevWawpgrntMd4zU=; b=trqZDCXcWrRiPxWujBK90yLKAAQ6baJ6HAz7FtW1flEuQhe7dyyHRmt8giA+YJ3ZI2X9X94Gr Nj5GiYjnQ5EDuQVqo38LSvF70OSJH/IFgp82QkOA5LZiaBTS/SjB6Ro
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit

The OrangePi RV2 carries a Giantec GT24C02B EEPROM with an 8-byte
write page. The device tree declares pagesize = <16>, which does not
match the datasheet.

Fixes: ac436e6879f5 ("riscv: dts: spacemit: enable onboard eeprom for OrangePi")
Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts b/arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts
index 790234f3550a..8fd95c8f9db2 100644
--- a/arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts
+++ b/arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts
@@ -185,7 +185,7 @@ &i2c2 {
 	eeprom@50 {
 		compatible = "atmel,24c02";
 		reg = <0x50>;
-		pagesize = <16>;
+		pagesize = <8>;
 		size = <256>;
 		read-only;
 		vcc-supply = <&buck3_1v8>;

-- 
2.56.0

