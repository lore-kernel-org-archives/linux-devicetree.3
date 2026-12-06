Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796574891;
	b=zBPlqx1eC275L5DK9j7sSWrKc36d49iW3CcuDFbXsTRoKmH709TaVRxUYM0WGGKWNhhg
	 /DgQIO/et1heRIpGTGf9Tx0Ukp5H7jMxSUsFnaqVSFgPm0mEXoYDO4DWCI/9waNOOZjx0
	 nlVnJ706kNs277hpQ4d0ADVgtC4W193DYBrpJFxsyK3s88yG87foVQxqcV+wp5e+/fX4D
	 XwPvAqzyLCENWo6WFbPDJ9PW8Cbzj7uiPJ68D6HEECbZaKI4qkSQebpG9OeLBCi5uCV7K
	 loLzZv1ivtzuX/cjBROijVuHKHUEvHc5sqo8tmbrxKtmwH/WQ2sdvVcQNnDm1rYdOEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574891;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TvESmfFAejBrlSvC6n4teKj6OM4w8Ufz2OpfQ57OvpQ=;
	b=Wsq2xXIg6QPYZAQ6hMh4hotvt9f6UVPrQgt6K6wKsnrTmVmwMVmXulWyywc0mxdoJ2Ea
	 G0QiP1UgzkkByFuSCVxT2NTViXhgLrPehRcXQ9LfGYhctCa36OOduaRGLImnn2aRdj7P6
	 pkqgJVDPsk56krh4zpmxJ0UJ36sPNLSqJBltjV00LqiYEybgyH0cuE5At5xBMfcOuDd+8
	 JZ0fcDJ8QfdQltF4Fr3i/Z2pE3PzOUKS6mkLnJJkVQK040z9DEgLQyMZGX0FLBSMTJAmS
	 I4iRpQhfi9PeQzS2BJvX4tkih58F8+Vs/ZjVVPMYjLeT7qAU8cZ4V4elxbqGJDB4OWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hXR/xhJz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD9E606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 16:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXR/xhJz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796574891;
	b=YK42tMdQwTyxozfM2c28ntblzeDYebGxMwc+pnNPpbWmys68Q8z2bXNzzkHfKk79CW6N
	 uxBZFq3vcND4YZzFZ6P26IaAgbh1f5nNx+Tp7eznXWCqQLg1atKoLQFpOti3bceOF9//H
	 gJB9BOjSIvv68n57o/tJWVoj4gpE2bhuYkshi1mL/EUdvnvxJ+W16qR+KatnAqHsTMx2B
	 Vn+mDm02M1MFLdTBniv2H8dWwKs51//Rd0l6JM2v2mFy5dlCtovWhjaMCl9BpzDDjb6CW
	 ZNWslh/DgoeX58iXBJCSNeEOrLPBLQhcgHN0Th/MIKDEBdQt70OtsLn7RkC4UfvZz7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796574891;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TvESmfFAejBrlSvC6n4teKj6OM4w8Ufz2OpfQ57OvpQ=;
	b=zpEAHEhlMMmqBKhPp+ahyddOktEZtQNwSS4ptJ6XwvvxjuUK7WyR4nRHbTuKqeA1sYeE
	 22BRtRE7i0sByn9pZdtotdTfKM2Zc4f862LioPO80nheKadmdpeb6bmij+5DSZi3vEu9a
	 FxzF4bIemtxzjiSYxdyAxNKI3lOcPunsLE2D/8jPrXXha12IR9udcXhgIIDsHjjT9RfwT
	 MSrkEQvf6kVZhUazXeyIi+Fw3o8CKu6GoRHcVVDXqGUvfW/ie/c9iWeK7oRiTRR1hPxkC
	 JhaZ4dhyDhrT6ro2vhSMAB1nfiiJMq+ZaRDjMDbv8cv48yBEELRVNz1e93vWJEP/ctw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CBF9F1F0092B;
	Sun,  6 Dec 2026 16:34:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796574891;
	bh=TvESmfFAejBrlSvC6n4teKj6OM4w8Ufz2OpfQ57OvpQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hXR/xhJzv8TvMGbOTNIPw3xibw9kXJec95VlU4he/nlYDnCA7DJXn2UrZhKddhavn
	 L6pLTTVC93i1+ennq2tZxubPVemNcgBXEjOxMnPFEeB/2E/dr7VibJ5FuUsob07DiG
	 0q2fswgwIQWiLcreFnWjw0d656Tvq6NjJB7FqsIV0bhto/6jQUG1c8xmoXLtLvFuES
	 67VFMqF024IV1tqPUQ7bJjWHz5DSPrKL2n+SAO497qFZcAmJNo1rFPexCwGHLlGp3U
	 0Sivt0jr35rRGEenXnh0dLSlm/EzG65TPweHD5M84166ORWzGUe7TQVGP4aS4Cii2O
	 Xakl/u+8ykgjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2CAB3507F9;
	Sun,  6 Dec 2026 16:34:50 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 07 Dec 2026 00:34:47 +0800
Subject: [PATCH fixes] riscv: dts: thead: meles: run the eMMC at HS400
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
Message-Id: <20261207-meles-emmc-fix-v1-1-1d532de0fc82@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMBAEf6Xccw+SUKz4K6UPMW70xETJqRRK/
 t3Uvu0M7KykKAKlU7dSwVdUnrmB7TsKN5+vYLk0JmfcwTozcsIDykgpcJSF/XG03tgBJkZqp1d
 B0//gRPuad62f8x3hvcWo1h8Bn03YeQAAAA==
X-Change-ID: 20261207-meles-emmc-fix-a871a014e0ff
To: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Han Gao <gaohan@iscas.ac.cn>
Cc: Han Gao <rabenda.cn@gmail.com>, linux-riscv@lists.infradead.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796574888; l=1147;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=zHTPVE/DIvSTDUGVjJ+q+oTzgxgJakf2b/t/nS2EuDU=;
 b=BmQspJ3ILzkFOD6IdkFSDrkwVlZ5bqMNam1Kjq1mfQmRk7wjWaivs/Me32E8+WPzEs2nvBh+p
 rss9W9hYqZ4AyxAc3UXlWBxZ4Aor5m1UBTlGSMns7Bs3X7VobA14hLs
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The eMMC node limits the clock to 52 MHz. The module runs HS200 at
49.5 MHz. Reads reach 43.3 MB/s.

Run the module at HS400 with a 198 MHz clock. On a 16 GiB Meles with an
A3A562 module, reads reach 163.7 MB/s. Two 256 MiB reads return the same
data as before.

Fixes: 8360e1bcc246 ("riscv: dts: thead: add Milk-V Meles")
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 arch/riscv/boot/dts/thead/th1520-milkv-meles.dts | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts b/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts
index 1c9de6b37a3e..f23a22c5d08c 100644
--- a/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts
+++ b/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts
@@ -100,9 +100,8 @@ &dpu {
 
 &emmc {
 	bus-width = <8>;
-	max-frequency = <52000000>;
-	cap-mmc-highspeed;
-	mmc-ddr-1_8v;
+	max-frequency = <198000000>;
+	mmc-hs400-1_8v;
 	non-removable;
 	no-sdio;
 	no-sd;

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-meles-emmc-fix-a871a014e0ff

Best regards,
--  
Han Gao <gaohan@iscas.ac.cn>


