Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251660;
	b=TT3Xl+WpopKHe6cfGCS3m31ksyNDoaJAhyXJbevtNmGpB2mnBJMS336hT7NLcc5sNkUq
	 GjPUZtrnyom2kKbxER0ePrP0FZDkshCnDq96P1sUHjHFFJUchxZ7y7oqpMefrDqqvReop
	 wbi+15AFctb/36nwgNlI3+vJ2fAdr3zBGzSYWoHUJXF/w9oncE0QbgpyPzRLaRrn+VFLI
	 nqaJ/fyRwVQ6p/oub3YJTt9wM+KomS/4siPaZsO2SzUdXW6ImToLfNH0dqbMhDyGrKpfv
	 6Q0VIL9ZrOUpqOOzojpe1T7bpKO/hwqWXZ+Ca1ELvrkM6zk/7lAowOTQLoJohPhwXAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nf5daXZnNQsnr+9f7loWH7oqqgQWJM58MHkPl9D2Y7M=;
	b=GC95+1IDlHpaJIBKkoIGsP+ms+llyRHznmviaMus3ZipE/l+/x7UBAqfrDxKoadC5OpH
	 5PzejVt0rz5o+IU4gQAvoeQ0A8nbXihjCcpPsRhE5kCmmPuTVYt1M7fJsvkjE+WLCyMdH
	 lthdLYPppK3B6yC8uJLUbI5E1kzTQU5KT5TF+i/R5HwjeYW/XCMJTRDigYcz8gSt0M4i8
	 fx7LuQuHhSunoQfYt+QlgLpjjNUiCnoX6nMCAKY56tnlMDAd/BHC8vSQIIdBxLJAL+xsx
	 X0vjzP/3M24hqAMh8yot8RX/8apIzZwL5/5ceO4GnMwrYLu1KUa1bMiVxVuOWqZ1liQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mx5J5Hnn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1452C606A32C;
	Wed,  2 Dec 2026 22:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mx5J5Hnn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F7C11F01804;
	Wed,  2 Dec 2026 22:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251659;
	bh=nf5daXZnNQsnr+9f7loWH7oqqgQWJM58MHkPl9D2Y7M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mx5J5HnnrqEcCTVTt2w3kzlJkt18OcwzAZ1VWGdrA/qUPlEZ5r4KDOUGufJWf8fAO
	 jdfC+qk0uXpOOr64ZCp8/w+u/pYASwkhp+sJJR+rGUJJgn8Vl1WHuO+TU6IXexAftQ
	 N6O7xZvfrmKE9Xl4UBSf918kiETiXDtzU6wDY29NaQ48BxZUrZgaPjw9iwqkUYzDxt
	 TX1IAJcajdyyGZUmcY8T4/PG2xu2/VgwzZfzfktmr19raqVCNdvofVS+pCZkfkRxUM
	 E9pjYej3Ia2W0ou11+H5HOwOwY2SmHTNqa6k1xYKUKFtbKZ8k05Lb/90X0KPQZxujS
	 RPsOCKVTmpuAg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Navya Malempati <navya.malempati@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: nord: Add RPMh sleep stats
Date: Wed,  2 Dec 2026 16:47:18 -0600
Message-ID: <179625164007.296460.10854450734946590782.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-nord_stats_node-v2-1-2ed355718ad7@oss.qualcomm.com>
References: <20261130-nord_stats_node-v2-1-2ed355718ad7@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit


On Mon, 30 Nov 2026 10:40:26 +0530, Navya Malempati wrote:
> Add RPMh stats to read low power statistics for various subsystem
> and SoC sleep modes.

Applied, thanks!

[1/1] arm64: dts: qcom: nord: Add RPMh sleep stats
      commit: ec358c2944d9cd3ee2741d8fb9a83e10175dde76

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
