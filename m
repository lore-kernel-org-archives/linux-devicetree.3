Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117106;
	b=WD8AZpZ0oh7gVYsJjB0yoXm3VkVyt8VB8GRv/Scfm/A9lmXE5PvaH7WmkoInouqErYAU
	 1uzZvYc6WldNGgDTsKnrQ79AGaCYr5C5CQRWkZHFPntXFo0xTKcLRmrpBMliYaN0NS8Y9
	 NwRR0x0TfGFGM5Y/2P/7uT45ymlw8lxUIo1NQxH3mReiVnM8c1FC/labh4omwTKRSAJbE
	 XD2MqUkk0kbb/A1kEooKcWH6ov9+DcM8bGWiSmhXPofTjvDDD8xbnxtviJt9uK+hqPRW1
	 lJQK3aj9P/poI7PLvsy75ctV0WXFYBouyKn/gDb+Z/gCTzc6jomaWQgjJ9iQ52pm83A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117106;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=dq+ID7FAtdcljZ4POSlCeUgAZFqcMYg/JPsUedQ4tyI=;
	b=2Z/3ibueqODi81inPTfyUaVGtqdg1kDA87wydaE49UjjNQ4sgZTYdIwkugZb3T5zZaqx
	 YuP8afMGPQxNgbKH0Na5cWwPbecSv6kJCG6nEzuAkbXu6N/zZsznrB8tGng16cqF5ypA+
	 Pg4dccsgcqW5xgZMlCoAiqlsaRaljC/f7Gkz0vZ/VIV2IrJCK1bOTCjSG6c5IY8Az66AC
	 lTv+wUeVE6kg+WGNi5BVRStxV+ragVi86Gqdar4xCPNcbUO5PD88TI32/dwtt7S6WLbDY
	 sgnPRrXjhwS+6Hz2/I0+KKkxG1V6a8q1+BzEQ6kYEYSW8rob3MoEuhmgSd3g1xzwMJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F39D606A32D
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F39D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1699398a91.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:25:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117106; x=1796721906;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dq+ID7FAtdcljZ4POSlCeUgAZFqcMYg/JPsUedQ4tyI=;
        b=bS3+ESy43eqbidUs3wnpKmpgPKkPJWlp1tgXqmEhJGhMSrpG7wIU7S8i0q71JrV1y3
         Z33dwW5BKEaLUyYqVHBrL06XSH7RIEM0MaaR9ZZnC9+p1oaK03UaCesWdL4/s9HYIEOq
         KieDS/cfhTiIFvA/kmah77fhQjAYyxwTTDU03nhySmIA943UQxjv2OePl2MzDpfJZS8S
         dzxUjXdDrFp3oEWzFNQjkKYFZFb+nwN4Rl8thbR+N53ELqPy9CK5cwEr/tZdP+yLCV1K
         33+QmC5owzInKc5IGBl9PttWOxrtEzALiR6vq9MFncLZs4Ff4lm+U76bw9WvIycYBzpX
         waaA==
X-Forwarded-Encrypted: i=1; AL+hErEdLzMLmdn94Vc0XgKS2CSCP/T4FtG0r0o5x39BsG2qfFr9DjXK5ilOhPLAq2D4jqLXpiznskp22VUT@vger.kernel.org
X-Gm-Message-State: APuU4Z9eLoUlr1DajBxD2z3Tg+rJpp3zadT327tT3YTz6DTPx4ZftEVh
	EKs69jpReYgVjp/HFhcxbJwEZ1Zw/gkuGvX0CQf2TIZykcyYUWtuVLbEFg4MSRRn
X-Gm-Gg: AZFdTZe/dFVQFCb3V3tGGFKvIz8ohIJzT2upy+z2ACIsjXV6uEppQ958Wm01YHdr3tu
	t4grJDjvM5jgA/vR+HXm7Mp434dXVVBr1/zMSojekIfCFPrvzXj2xsWP3WBmA1VZi4X9U1P/zl9
	ijM/fHKz7kamyS4v+HYn50yZJ4zfmrcrLXXMRqURVRFlJjmqK1A8ebwdb5cqR9CWooBErwP8Btt
	LzcwhmGV4Dh037UMQ0LEC6HmrtLaxxiGFcKPsC1Dtc4G58e8ybgKWhJhNemtvkB7fxJMlxU1EOg
	tWYlxOEg2mgSUfqfPmrekY16bsKyaDE4gSzQYOEAStl36Miwop8u8ZK1lAXJg43V20QiTRdB56K
	q9x5Yj+STvAcg3TGLHueljpF/xxP6Jw7NMMFeeM2JQ3g2Pj3ezq7xw1n6jcGKTqALJGfbAIT7cr
	Ya978H6Omk9Cpdb2wr0vE4C0E/9i8wvtY+brvoSiNVWSEzeG+7JtskTxeqaRCjm/L6xQpj9Hrx6
	wpYa8M6/ItNXgSVIQWExoh28dFc6iaNYgxSzxY20s2LWFEOpPSUXpoDDmWtNCDpjN15ul1NsiQL
	5nvdFkshrXFSDBSp7XuNcOB+glWTH6BVY5TH38o2tYnxlOY6ZAfRXh5gf2njMpZz5FYXE7nAe30
	06XFaBJvmj6kTs1+ejZCVlyIV2eXlyVbepE07QUNt8ho=
X-Received: by 2002:a17:90b:5346:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b41c9bbe00mr34176146a91.66.1796117105727;
        Tue, 01 Dec 2026 01:25:05 -0800 (PST)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com. [74.125.82.179])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm59809973a91.12.2026.12.01.01.25.04
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:25:04 -0800 (PST)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5724125eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:25:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGHl5c4kucuuTYmxnnLKL348QpY4uacGIzp/deUisuOy06YOoFmtTlBemcGndXtkek/J8CYzspfkM/t@vger.kernel.org
X-Received: by 2002:a05:7301:c00f:b0:387:7d6:a91e with SMTP id
 5a478bee46e88-38707d6aaecmr7246716eec.6.1796117103856; Tue, 01 Dec 2026
 01:25:03 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev> <692d8ade-7578-4c76-98f0-8329d4226500@bootlin.com>
In-Reply-To: <692d8ade-7578-4c76-98f0-8329d4226500@bootlin.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 04:24:52 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ7jNYQzHjQZAD9EQdrJPOnXPs-w_sXbnAYSZNuDmg6_Qg@mail.gmail.com>
X-Gm-Features: Aa3M54piLGfsUZiVGYRGgG0UxIZPAp_tFvd7hj2a3w5ycBdf4GzlYmKfipy463w
Message-ID: <CAPY4CJ7jNYQzHjQZAD9EQdrJPOnXPs-w_sXbnAYSZNuDmg6_Qg@mail.gmail.com>
Subject: Re: [PATCH iwl-next 4/4] e1000: disable EEE on a CE4100 PHY under phylink
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Maxime,

On 12/1/26, Maxime Chevallier wrote:
> I haven't looked too much into that part yet, but this seems like a shortcoming
> in phylink itself. Can you look into why phylink behaves this way, and
> if there's no justification, maybe address this in phylink ?

I looked, and it is on purpose. When phylink gained EEE management in
03abf2a7c654 ("net: phylink: add EEE management"), it kept the old
behavior for MACs without the LPI operations, since those may still
handle EEE themselves and pass get_eee/set_eee straight to the PHY.
Disabling EEE in the PHY would break them. The same commit describes
providing the operations with no LPI capabilities as the way for a MAC
to say it has no EEE, which is what this patch does.

Thanks,
Joseph
