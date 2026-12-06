Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582281;
	b=LxsqkqbIPT3y+Q0rYvc/h3OvB2nUVOm3IuF9he56LbXHiQ06JeVBPqa2z7iOF4Yac+Re
	 sRIO+iEpaOC1KSNV4dRuDQFyNPndmVXX8D9NWw3HVnvWuQwIUmqyfRdl9K0YgvZHvlyu/
	 8GVLgAWhYfJ+xuBJByrTwE7EfKS3VKTZtGWbd7yOk/Vz5di1Cz+pzMOznVXF+A+Skytbw
	 U+v8cfhMbB8erfLI6SNAdQl++MYIFcYTaXOB+kuOPbOtyXWymTO16HlIf55GQENSxayWw
	 /ikuogHbfEAxU9T7hBAXnRYPiRWVikwFN+pXLsHcisXNXeWa65UqE7Wn3fB0hxtsQRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rtEYNOVmKe75vPFuvwso2EwmhA54rM6vskPvW7eLJtM=;
	b=cq3yBwjIsBycbSRbugwujWDgmH/FIeLiAOORKNlainWRR6PY+p0JrrlRYrMayfpzojTe
	 OaeLHz1SphwG+w7bCo8Xj+8oLvUmgpnh9yMZAieafPY8n1lMrgv9PtIrhixLfYeMKsz3K
	 ztCUZkeMLzhy1aOpSRNDOwI/3mFFvmdMEYOOv34zXaPigkDg3zYTq3WHa13gpV1rlpQGW
	 1TiNoOhlK5wrSMknvzOHNCP26lnUtHX8r7oeGajAezYwmTa9nQREYGFjpQN7BJpkTMt/B
	 GOvVXuthAEktWMa8emLD0sFG9P7tVTnad38POVDJzmVmUVrHAurQ+iXqum2sFdubaNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pardini.net;
	spf=pass smtp.mailfrom=pardini.net;
	dkim=pass header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=ByK+6OW5;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F22C606A321
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 18:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F22C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pardini.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pardini.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=ByK+6OW5
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5272b99fabso158130466b.2
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 10:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796582279; x=1797187079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rtEYNOVmKe75vPFuvwso2EwmhA54rM6vskPvW7eLJtM=;
        b=ByK+6OW5lPtcwpwr3iTLEGg6Aw+rh2oCiCT5siFXDbqNn62qcU8OZyT1YQGufeqIEw
         TcaW3VUDsylkCPzCXm6+KZxu8zH0PdeWu88heQAF/7e743wvSi9XmcIxcPRjO0bWOdGU
         vU7MZUr6P9do0tpRq5KwVBgGjf19JG+nKYk2RHbiIL9Hbco2TQl4Nx1ronJRs24PSMA8
         8D+TM7JrADVjCm5W06kwVDCgPHRB3KKTzYyLxTx+y7qfkpws98CYpqjZlhWcYMUI47RQ
         QMXTncHMZ+3rcY7ZwKNDBjDOHYUIf3ZABNhUhKp30E6dwp1QKH4GvWDz02Au2HFJ4o6O
         hr3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582279; x=1797187079;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rtEYNOVmKe75vPFuvwso2EwmhA54rM6vskPvW7eLJtM=;
        b=cP9Zd/Lgwt9+MOd0JzSGPYyBqS9oGZckJF8rLBpFwSig8weaR9VRSvZ3g+exDVgKsJ
         rXE2Ayvs83PkYhh4kuq/g5Qo8xbKuMJL0pJPZoIhLVOvOohbtOW9mOMB68X41wGMEEsv
         JTAJlkP2PcphruuVsorvJT8QQK6ccTUnFZCc3QEzKZDLJbWVXDHvCM1r7Y4PRYkwW+yE
         HkcNpdL6p9VXYlCiH4bz/SAWkWhOkci1D7HQ+Y6Q3X8y+56O6m60xlMFRfCP2oNqYGPR
         k9zQOFagv4YmwpbD4EQrhrRUk/YNDSR2+rkwlIR0h3o/TD0Ix62J1JLha+Z5HsLDIwaz
         Ll9Q==
X-Gm-Message-State: APuU4Z/qbtTP60woWC/zeImI28+JW8IVvQlsC/cNP6Wa3bGa1YvLC8Ck
	NYRHH49IAvnUO764GEowWDdbxBEe2tgv6U+zoMSJqukDDGTgXpCsQkyqoDuZG75l5g==
X-Gm-Gg: AZFdTZfI67YgHn7Dp5GB0OZ0HFU8Gbc12Bowmn2vIcXi92dtWfHGmzuYhtsITN6NiXe
	jg4sVn/nxM+YsT2HfpJ4j7nfcfarayti7J3/yizC/7g95tjue/NSbdISx14nT4EOKspWPcJRe6l
	lxyHHwU5fxiPA52nebW5AGe8sW7kxxBBZEEBw+0WmC2KarZMSsYLLkepGYRsw9zk/hwk4uuwMWW
	j2DBYpgRCZCOaf8tXEeWFZS3NpO8VAoN7j12P0ppW+6M+vcYgVN7NJxO47MGUCkpQ2Su5u7O+l5
	Z9fcMqIf71NkYjp/NLd3MXahj71kQoFpb7d2ncsETYDi7sefAfFmLlJzIVu20Fey442C6DFP5WR
	KtgoFtRnCoqgqpouidDoPLYh7Wzt6QrrD7GRcAdOe85uWBpNgHojj970vikjMLXIDgKEvysOvUn
	NU9n7NDKkNY78jeAxyPB2z7ZbxTyeGpudQGAgWyiboM70kylkpoIjZ5Z8ngFHLPGGSsdRZK9SVM
	Zukc6Ssm+XukjNfx3HNnglhxoNt5at6NNhRXebFjUaIscs8jasKO8HaYwcvFSIV1mIILmfcn0Rf
	ZmExb5d4P9d1W9D+L8oKbA2RWfvIBCMC7LQJzpCqn73vKwZ0iBXO9gBVHXm/OQdN4U+q+fe8m5X
	yshDbeALkB9QaYOn48JcgOoRJLiLVbRZZYQqg7hzbWlGvE+L5Fgez6sg6bdCqJb2CCYMJ4ade
X-Received: by 2002:a17:906:3718:b0:c52:6301:f577 with SMTP id a640c23a62f3a-c526301f6cfmr353308166b.30.1796582279415;
        Sun, 06 Dec 2026 10:37:59 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:8c4:d1d9:9134:b015? (2a02-a466-4d7a-0-8c4-d1d9-9134-b015.fixed6.kpn.net. [2a02:a466:4d7a:0:8c4:d1d9:9134:b015])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380300sm357124366b.23.2026.12.06.10.37.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 10:37:58 -0800 (PST)
Message-ID: <b5671e2a-c7c5-41dc-9b17-3f2f4d784a9a@pardini.net>
Date: Sun, 6 Dec 2026 19:37:58 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 06/12/2026 18:38, Ricardo Pardini via B4 Relay wrote:
> This series adds support for the Mixtile Blade 3, a single board
> computer based on the Rockchip RK3588. It's notable as it has
> two FUSB302, and a U.2 edge connector that, with a breakout board,
> allows for PCIe endpoint mode.
> [ ... ]
> Patch 4 adds an overlay for a board-to-board PCIe link through the U.2
> breakout board, with one board in endpoint mode (tested Gen3 x2 with
> pci-epf-test). CHECK_DTBS gives one warning for it, vpcie3v3-supply on
> pcie-ep, as for the ROCK 5B endpoint overlay: the driver uses the
> supply in both modes, but the endpoint binding lacks it. I might send a
> binding fix separately later if you all agree.

Actually, Rob has already sent it [1] and it's in linux-next.

Sashiko flagged it as I based on v7.4-rc5.

Thanks,
Ricardo

[1] https://lore.kernel.org/all/20261109184948.477095-1-robh@kernel.org/


