Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795904244;
	b=K4u91KHoCYKfYfDzw0dziBK2JAXcWZGj6cYk/dWQ0oTZ3n7beUfTxgi/6bRgs4B7xeXs
	 C4VujMkXuWVAFjauxf0obLOh3aXKrlzrWUnyoO7UQMWaTeqiHACcP3SWA95EAq891hgQD
	 kggAvdHXvrAt3qyq4GWlo0JCmj3MHyW1zhppjXelMJ5ip9FMy7gcLeNDyd5hN2siQ+k+j
	 0di+JXpj3hNN/dDOxBnc39Skg3MpvE+9t5gHfdEwkH2aJhia9s62lXUv4hYiP7tfPSLtV
	 qELjE8U/Wo1qyALG4wrZuxM1ATSPP2KyUOY9UAE1ChNFFO0Vuc5cbGH14zN39lxL+zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904244;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iSUKGlMfzARfR+mqH2EtSnAE3HxOmMryoS9qud6BekA=;
	b=EM1uEKMb6kR+0mtAxcYVmTKQhdnT506WE06ZOO3jeAp4x8nUpGAIAVNUh0FF+fGDFsDj
	 PGRIp6nZ5Gg9+qTV17yPpfbd5FU+37/kP9WMLqCmYiZj/kxiWyvvbKjDmVFb0jeCI286I
	 CwzeTB49tV8CkBxEINQmArsjzKzhsqx8WB6mZMLhQmqqKtonCB8Ggf10IP0kBKjG6e0bq
	 Xv8wJtjIrnZefUdZgw+GfH8fzRYdu/28foAjrxY6vaMyjRZDcvDNCHT0PZjowtK5NzkRa
	 THnLevsmRoG8X9TGi0snjTDmtWu5BDoicRirngRs1nLHDR1Di3ZgbwTdCMc/PzBIVKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kwiboo.se;
	spf=pass smtp.mailfrom=fe-bounces.kwiboo.se;
	dkim=pass header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=dCmjVBv1;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=RWVYeWwN;
	arc=none smtp.remote-ip=121.127.44.73
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B16D606A31C
	for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 22:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B16D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kwiboo.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.kwiboo.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=dCmjVBv1;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=RWVYeWwN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=fe-e1b5cab7be; t=1795904242;
 bh=iSUKGlMfzARfR+mqH2EtSnAE3HxOmMryoS9qud6BekA=;
 b=dCmjVBv1WT2I9twf0JR3KGVnFFj78kznsI67W9aKtCytz9P49p17adRC65ntC2FveIuo6Unzb
 wzCksBESU5jIwcyEXEprA1/syoUf1dOS7t2H8UQt0YslUfUf96NLenXiFhNzI9UTcqQcl9SAkVf
 j4gs4kmqlGkBV7h70prlvaTNVO3ullVffaSLQVlcmAta6ZGD5nVudniW7dLcOnSJ73mzz7fuBc0
 vtA+fxgaYEEzRlUpZtfR3b6TJzma3oc4EtMO4KLMnD/wsYci39bV96qHP10Q9fHamnAr3MnM5O3
 jIphP6a4uRbqLfXJYhRBnaujqOFUsmEuaDrI1Yle/AKw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=default; t=1795904242;
 bh=iSUKGlMfzARfR+mqH2EtSnAE3HxOmMryoS9qud6BekA=;
 b=RWVYeWwN/l82mjuMGeC14pTTVf+GqsmdmxW9L9yM466vNELBKwn4hGMyX3b71QFHPcPNuhv4l
 cSWp4Y9WM+BOVNBuyOurZyJ3d0hvVfiZ7lMlk5Mfjhx1fzMAtl0xfkh4K2z1yybU9BB7h+Vc+2S
 LAI/1K8bH+6gvmLLoo069qY=
CFBL-Feedback-ID: 6b0b52f1265b4cf8ece3f835:bc255828cb1d5d1791315c0dff90c22f
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0b52f1265b4cf8ece3f835
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 121.127.44.73
X-Forward-Email-Version: 2.19.39
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Jonas Karlman <jonas@kwiboo.se>
To: Srinivas Kandagatla <srini@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jonas Karlman <jonas@kwiboo.se>
Subject: [PATCH 2/3] nvmem: rockchip-otp: Add support for RK3506
Date: Sat, 28 Nov 2026 22:17:11 +0000
Message-ID: <20261128221713.47445-3-jonas@kwiboo.se>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128221713.47445-1-jonas@kwiboo.se>
References: <20261128221713.47445-1-jonas@kwiboo.se>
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

Add support for the OTP controller in RK3506. The OTPC is similar to the
OTP controller in RK3528, except that reading from the last 8 bytes,
offset 120-127, fails ECC on RK3506.

Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
---
 drivers/nvmem/rockchip-otp.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/nvmem/rockchip-otp.c b/drivers/nvmem/rockchip-otp.c
index 7eb834516ab4..3422017d391e 100644
--- a/drivers/nvmem/rockchip-otp.c
+++ b/drivers/nvmem/rockchip-otp.c
@@ -345,6 +345,14 @@ static const char * const rk3528_otp_clocks[] = {
 	"otp", "apb_pclk", "sbpi",
 };
 
+static const struct rockchip_data rk3506_data = {
+	.size = 0x78,
+	.word_size = sizeof(u16),
+	.clks = rk3528_otp_clocks,
+	.num_clks = ARRAY_SIZE(rk3528_otp_clocks),
+	.reg_read = rk3568_otp_read,
+};
+
 static const struct rockchip_data rk3528_data = {
 	.size = 0x80,
 	.word_size = sizeof(u16),
@@ -396,6 +404,10 @@ static const struct of_device_id rockchip_otp_match[] = {
 		.compatible = "rockchip,rk3308-otp",
 		.data = &px30_data,
 	},
+	{
+		.compatible = "rockchip,rk3506-otp",
+		.data = &rk3506_data,
+	},
 	{
 		.compatible = "rockchip,rk3528-otp",
 		.data = &rk3528_data,
-- 
2.56.1

