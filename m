Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071887;
	b=d91srZXQl0FddTbJmkcxkFFQfq9HP3xxKTXUhZEfmW3OQkc3lbWcCDC94vr43NcKQZI3
	 7TUT1vjWhnGAI8WKfellAMHVHu16b8ox6dG0hYMkmbZxfHdIPc4SoKsQCWwE/zHTQtKSP
	 D/HzxxPPxxT4as1sYV2Bl+J8tdCpB65JDAMRcA/+wcRrlBmPt3l7vH6uJOsZApJnM7rxe
	 a/MsJdnW/wDX53ncBeT6BqKD1+ybHM4fUu2TYM6XMSV5t7QOZ/zFlUYn4eFp11EEX6Goc
	 15eJuUMLp9rDNTAVW26EwzF+lcGNBvCy3Pzdjmmk+kPn3iUEY/2SMqghih8YdI+yVFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071887;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=YbDqE12s6NlggYPogtn4PiI7T5H8j3Svbq6Pc29djf4=;
	b=SXObtgBA88NdRnFQxoS+lVt/f+vZYsohjzZk8Zmlcy2c1P5Tv8ewfJBCQnfSukEkgb30
	 Ud2dEFRYM5Tylo5UtKzfRUno2Yi9j1ILz5Sle+/CqmBa+HRukn3QgZKf1isTc34aaskTJ
	 9+9ZhYvwOYLsXRsuX/v1r3S4PK5bGuNimFW62me9aA+1RjiLxq8bGyxPazawd4Kj0F21S
	 i767bwVYX+cInjGFYbLyZIxVO5bBxQ4NMOtNXJ/4c4uc0yVL9D15Y9eNTm2AbufHaVzYa
	 2EdoBY5uiQU8MCJqadizE1YD9o6eweKQbTWt3eKvPOPN6161Yx45XZ8PYcGYYB8wlvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNi+8n9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43192606A31A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 20:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNi+8n9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD7071F00899
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 20:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796071886;
	bh=YbDqE12s6NlggYPogtn4PiI7T5H8j3Svbq6Pc29djf4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cNi+8n9nsfvaY/ZKMBHIuQL7dxwu6aBCm/WR5N3UJhTWi3erAxfsr11321dC/BFW1
	 X5bhvapqpTw1sMNyHqMyJvyH9US9ytdc/uTEdrUNBeenN8iigtZk5EwRiBSQCkdqbf
	 0Rtnq9m+X6hKBgVta/ATnR/MZDpV2XcsbzsokAcYXRlk8DLDwgF3tOtr7PvFmVEEzn
	 LRezyQZTXtiVkJLriXf3x/1rYd0MxZs99QY4hTIRW8nMm2x7Zyrpzml+giBJAhO1BE
	 cFs0H0bBhaH7bJG8OR2yvVH7qbQ3iXjWSQQS82il2SOvK2S1qIy6+ybDM3l44Yxuqj
	 OtYOnZHjPpGXg==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c1479a959aso8698481e87.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:51:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE0K/UOSEQ66dvA2Mr58pYHhZh2jb1njmL6KzP39eNu9Gti+Aa5TyrxrCK1BkVfMr7D+GiqPmJ6SNGK@vger.kernel.org
X-Gm-Message-State: APuU4Z9a1Fgk7ozAErwbyt3wPcAC7SHPLt5ydLhE3TwSesjJo3u9RBnp
	igfSoBve7UpHEoRmanFjdqZ2v5Fe6rJPNsc5uih+m7tEbcdcKl0rjxvEyrR9FCYx1oe56mAKRPZ
	umZ75juFBmaxEykdzzDpGx6LuyLs2IPE=
X-Received: by 2002:a05:6512:3d8a:b0:5c1:4ede:6fc8 with SMTP id
 2adb3069b0e04-5c1bc808c91mr10642290e87.45.1796071885516; Mon, 30 Nov 2026
 12:51:25 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065249.2425224-1-praagarwal@nvidia.com>
In-Reply-To: <20261119065249.2425224-1-praagarwal@nvidia.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 21:51:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLmji3yuSLxAG-6YLvxy6hipE8o0z_m883kC-9uCsoCo4w@mail.gmail.com>
X-Gm-Features: Aa3M54qPUpkbVt7BBLuVrY_o0SJxVl028C29rEeiz1A9evzdtiMhlm2hURMtkSg
Message-ID: <CAD++jLmji3yuSLxAG-6YLvxy6hipE8o0z_m883kC-9uCsoCo4w@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] Add Tegra268 pinmux support
To: Prateek Agarwal <praagarwal@nvidia.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thierry Reding <thierry.reding@kernel.org>, 
	Jon Hunter <jonathanh@nvidia.com>, Prathamesh Shete <pshete@nvidia.com>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Prateek,

thanks for your pathes, I'm waiting for some review from the Tegra
maintainers and DT maintainers on these.

If nothing happens for another week ping me and I'll have a look
myself and possibly just apply them.

Yours,
Linus Walleij
