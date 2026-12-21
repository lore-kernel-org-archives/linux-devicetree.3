Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849955;
	b=jU6oDV36wQ8IauDIK/IA7u8LlB4XIPPNj/mxwG3Heb3WxFSLln/qNllXcbKljfUoTHo7
	 J99a5sbd7pdru9/nqYvoj4BcNIGq0ePbH5icu8jvYgsJ/wsBTXAVyC+/w0xiwGh30cTzO
	 R0HkpUsrEQ9fUm1KsFqOoGZUB5+8ycWkLsKn3LK3deHlnUZfncsJZYFV/j8g2ZHD9k8G3
	 wV73iGyr5cOz1FX1msNHXdtUOxzcBJHOW07+YFzVZB3KD8xkyMPJO0VnPzitaAOkOetI3
	 XyzUWU19CFbuLdDi/PBtLJO+36lejeklVLUTBi8mjDFc45AqyrsbCdQrF3NTiZs/0uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849955;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+3o0pIyJac2JtFOoYtuKvpBBoKtumr31hktjMai8ndg=;
	b=o8ufU+YJkREBYI689H/cVaOXqvqDMV3JjN+1SoyyYakLVm/t9TvWx8MoBPreJo+hPxRD
	 pO8n7XEc+ZKowwZixwRxGe7qY9cq6GKHrqqEnYMgziTdYurmrgGHBQWUmb2CQBTyyUOn+
	 X6axFR02SUu9jq7sNZAZ5O6SxlF8BUdnQYctu/8eYR6MRxYtHnAr1gr8Rv4PqI2MabAwE
	 5GPZJVhKvpLHPdSn33fD6FaE1AlpATnY+Gw00J6LiHkFIpY0ilyXVpy9MNkw0uz/utjEs
	 Ygc2VaXQsjeogZJuo1JKWQolJzkttgy66/KpN8C5DjRyEegba3yPm+2HFy14GByf1eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Td4qGu3Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB645606A33D
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Td4qGu3Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 057B41F000DC;
	Mon, 21 Dec 2026 10:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849955;
	bh=+3o0pIyJac2JtFOoYtuKvpBBoKtumr31hktjMai8ndg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Td4qGu3QSOWlMjGXf7QTBpJJ5qBocAQkedgzCc9CQgKgbdpzcpTv7R3HjmCSafL6w
	 2gmqzi0cIAN3QItBgRMvtD8nCvz30+qsf6qKU8wJEtrd8WTWzU+EShgQGRlqpNYDzY
	 t9oNaCUBzpsKZla7CzMs3Bk3yv37Ry7vrEeyr98iOLHfT4+PfOcxN8TToSUyEcdTsR
	 MyW9uqK7498I2EOgQgumnYuojVKFwYOCQYQ18dqDTcxjhj8bY/gpPnhqItZ8qglsNm
	 rzVgbf4Gfelw/ggqEXMwRV37A29NtO6yulLf6yNp7/Tr2ZTfIhd5jGbD36a2w1YLiE
	 fkMjwzCHK4wEw==
Date: Mon, 21 Dec 2026 11:45:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harsh Jain <h.jain@amd.com>
Cc: srini@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, michal.simek@amd.com, 
	git@amd.com, robh@kernel.org, sarat.chand.savitala@amd.com
Subject: Re: [PATCH 1/1] MAINTAINERS: Update ZynqMP NVMEM driver maintainer
Message-ID: <20261221-terrific-brilliant-peacock-b10fbc@quoll>
References: <20261208063259.739711-1-h.jain@amd.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208063259.739711-1-h.jain@amd.com>


On Tue, 08 Dec 2026 12:02:59 +0530, Harsh Jain wrote:
> Replace Praveen Teja Kundanala with Harsh Jain as he is no longer with
> AMD and not active. Sync the matching maintainer entry in the
> xlnx,zynqmp-nvmem device tree binding as well.
> 
> Signed-off-by: Harsh Jain <h.jain@amd.com>
> ---
>  Documentation/devicetree/bindings/nvmem/xlnx,zynqmp-nvmem.yaml | 2 +-
>  MAINTAINERS                                                    | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




