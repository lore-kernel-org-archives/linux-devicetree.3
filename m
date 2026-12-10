Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919050;
	b=FndEyWwMXR/Z5IPWdGKr8GdPaMGI99gnO0RV7/WMA1BodA0nzAjdTFG0c/KgztpxAFvv
	 f5Ln24JjC02EVrO+PNScAfPCevQahd+Kf0IBsbuxVgkyfDfcTXWkB8CafTWLDWd9aHi6q
	 uBsArUSYXrcvE4mIIu+0YERf+DXWRidnFkjj/iB3AT9zDGtU379XiweYCFbW59OaK5zrh
	 SR55g3teq3Tt3DzD0qbxXPnupdMukqp6H1lL82NVbEqpOAeKfDf6++4fSZouVDn6QIh8W
	 wRo28/jrQbMi+5XBkdj6tPgxHGH0nNotMUMkgGVTeLzvtc42kOPK0n+dEjmaQ4w8gkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919050;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=oU+Lvzspwsn79s3jag/HDeqm3tlhzZTQ10b/LEVB1WE=;
	b=dbkoCfhmvqYfQ+pTJE0P4Qm0INH5xUuvors5Xyczvp1xEZBAOhacy8gZDZM0T88zPkVZ
	 JXptRD2l6hnx+Wf8MphkqGOYwYDYQrpRerVLxJJhD4lFFXZFTDpGYEiAdj+ux9H4PUc4y
	 SvrOcVu9R8e6fZXlHPEYJKyEVI+yfkigfSax/bzGiMdBVliNaB1CtXcUY9NRWsJlVWOhK
	 /R8rzYWlxDgP0jMG5sZS3oFe/NOzPVxDTqOvd/FGbvKIGuNNDkuxuUxS4MDZwh8DmIO/W
	 sr1z30jTk1rRy2PhvxNh9QtLOKEtLdUdgEJj707YuXeWGwuJh2Ev0BwX1RrDCHNBJ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtwhUJmI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4B7606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtwhUJmI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50C8F1F00A07;
	Thu, 10 Dec 2026 16:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919050;
	bh=oU+Lvzspwsn79s3jag/HDeqm3tlhzZTQ10b/LEVB1WE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZtwhUJmIbNijS5Z5GNN8t75DpNLYlgcwB4+OYAiQSnra4xo/TS18LRih2Ff8lCZpj
	 pmzfLBJ8sLTfZ1DhQQpSbbwHSa1QkAaMBM0F8Tfj39yUicgVwcSuSeJE9cLPAc/obA
	 J48rsqWcWYKJO9OzyXJA+cwd7wOCbsjGt4zYxXIb2wkE9eDqqJBEZnKiNMG+Wo+5tj
	 d3a7Neuc0sFtF8nEL2TJ3nDX/TDEfqWkxzZxLRLrCgJ4y1M7MYbM6xbAexy2phPbz6
	 MjK6Sf4KeDTTwI++wZf9bjkRI12N83VbLFqKv1xY7iTcRk6g2r4A7gop+88sKbBzi/
	 HWvhzsMcyZ7ow==
From: Conor Dooley <conor@kernel.org>
To: Conor Dooley <conor@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	"Rob Herring (Arm)" <robh@kernel.org>
Cc: Conor Dooley <conor.dooley@microchip.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: microchip: sparx5: Disable switch nodes by default
Date: Thu, 10 Dec 2026 16:10:42 +0000
Message-ID: <179691902816.733238.15309217339401339115.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208234541.2804592-1-robh@kernel.org>
References: <20261208234541.2804592-1-robh@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=492; i=conor.dooley@microchip.com; h=from:subject:message-id; bh=glYipCvdaz3rDYCjdvkfSOdzlE7a6NBidSkQvpJr7QY=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNlS55nfq/idVxI/0Bdmc/XlYuM7Bj+CNmrLNiftvxDQc fMfa9OijlIWBjEuBlkxRZbE230tUuv/uOxw7nkLM4eVCWQIAxenAEzkyDmGfzrue9Y37786I1fd 2GXBwrajqdHVZ/8aG0zfwvXhdfjkgkZGhmvHKt782frs78zYgg2zV87actXVzYlVOujdO1cG/RO 9vawA
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit

From: Conor Dooley <conor.dooley@microchip.com>

On Tue, 08 Dec 2026 17:45:39 -0600, Rob Herring (Arm) wrote:
> The SoC switch node is incomplete as it is missing an "ethernet-ports" child
> node which is required. The node is added by the board level .dtsi files.
> Fix the issue by disabling the node by default as disabled nodes don't have
> to be complete.

Applied to at91-next, thanks!

[1/1] arm64: dts: microchip: sparx5: Disable switch nodes by default
      https://git.kernel.org/conor/c/ab8befe7a938

Thanks,
Conor.
