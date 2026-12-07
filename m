Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685558;
	b=K7ao8sbBUOOSrezDs7UHi2Pwl9/a+wRh3A01C/p7uVXLmw2zc2jvQP+rHqQvtIC4vYEl
	 CTnDiZdzVumcGuKWlYk1hN5EdIj4+40LeHJ+v6HynnG859Lw5mAaqBF3GdOQ2woWI631l
	 NaKaPS4erZpEGpbInRWwcrxXDDE/0RrIxV9AFDyZVNI6MXDFdxis4gD3IaqlHRGHKnCic
	 JlSig1sPNwaIUkRW3ezMyC1Dg0TDJlD05O7yHIAZkpF3LuCSMYfrtZJiuO78XJOLscqLf
	 YhmOu5Kpd4sVgFh7UGxCeNZWnZMqXlkYmwDP3rAZzC/Q4sa5awPwrvA9vz8tsUZv+AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685558;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GCJkwxhLs0c2rjwi0Vcotv1OgYlCKtM/ZXdRnNgEjag=;
	b=yhVY5tNw+iELu/7NbWxX1rXlvYEKXh0AEPI1ZKQMhedTAfrPrb9AsqF4mRqWA0wFEne8
	 5HJjuKV/tKJbf0p6GEsiOIh1hQegF3eP++H6Ur83krqPedUA6I1AKIxKPY1gJpd1TWGUs
	 KojtTSNuTBfUMHPJ3zjQbnobBDqSbnlH0BtVOOPXNX2ycZIBQQzfKylVGDAhI9do6KZ9z
	 I3Ir8eydT9C2Ht4ZXq0cUicNZmsFRvp3wtswYRofwKuH2kMzBSb3fJsU0OmCxHzdS3+qD
	 z+Q+i7gO9NVv7yphUWZcIyoDzgDpMJCwwBCSqt7TLwPCq357HT9/ndI5w/YR/nRwDhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgNhglf+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F6B606A6A0;
	Mon,  7 Dec 2026 23:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgNhglf+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F6411F00936;
	Mon,  7 Dec 2026 23:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685558;
	bh=GCJkwxhLs0c2rjwi0Vcotv1OgYlCKtM/ZXdRnNgEjag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kgNhglf+af5WA0WdIZl+CbTua1VbAII0vWfDyzkc87mYO/deg43QDVgKY3gQsTvP3
	 s0jQclvgTvJaFo8mOU3R7hQ6PZhTQ4/635ref4cb4XpIh/9IGww5PjOHcM5oe/Xrz0
	 lgL3k7jt78LODpMCzNJQJdFigwik0MhTjJtLSnkwlBzLvMCN27Po2Idu6QnA9cFFGh
	 5IQafE2BUI/cMzj1UhWw8h2RmPm3PBhotATcYnJr4anP5lNdJKOtnhafJTByBPrIU/
	 +6XvMeSC0f3RK/wzuxlFURAEw7QOkib0MJZCUmWKDEu5bdbtqjIdfEjSda9TM/QcxN
	 g9XId62L8f6Bw==
From: Bjorn Andersson <andersson@kernel.org>
To: devicetree@vger.kernel.org,
	Petr Vorel <pvorel@suse.cz>
Cc: linux-arm-msm@vger.kernel.org,
	Luca Weiss <luca.weiss@fairphone.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Sreeshankar K <sreeshankar0910@gmail.com>
Subject: Re: (subset) [PATCH v2 1/1] dt-bindings: clock: qcom: Mention also SM7225
Date: Mon,  7 Dec 2026 17:18:52 -0600
Message-ID: <179668553337.339392.5977287738237689198.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201141508.70243-1-pvorel@suse.cz>
References: <20261201141508.70243-1-pvorel@suse.cz>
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


On Tue, 01 Dec 2026 15:15:08 +0100, Petr Vorel wrote:
> SM6350 GCC clock bindings are used also for SM7225. Document that.

Applied, thanks!

[1/1] dt-bindings: clock: qcom: Mention also SM7225
      commit: 5f27d0f60ed5babcf46666447956d2e745aa5568

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
