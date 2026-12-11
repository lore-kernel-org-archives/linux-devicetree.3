Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002366;
	b=4uCn36QokT0EnNLHoxQQOfSj2w60ORmi6/kZli+0Enmbryz0ZV21pHAoNM1eD71p6XcW
	 xMETo3AyMqAO2J5GITvzz3xxDIVO1mQqE5BuG2fPZ4vEOMRHu3YG1iUbZVq1F8QJAFMrs
	 DpoOTL1LqWBIuEu7fJJ/PYkhpqd2k1seQQj44scSvxKOBdmFUJ4bVe3E5sooKlJvBjv1c
	 y/ygZSWJ8V9G9lgvFVW/7NZpRA5Cib2d1tzOOaM6UNbHf/sFNLs/LqQJ1L7+6Fl7VpfXI
	 rIEcigq5X6ViXsmzEB+L6zrcdwWUi6kjLFclGxsUIS7Ydf0q6MZjobH52IjLeJ2zjRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002366;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Qgs61bF5MHOS9XGExwcwXjK+aQ/dhjwAGScOvqsQK70=;
	b=0w1LfeUl+Px5wCuUFBKntNSzrQk3XjVWoi3bwi4NHiKjStznDBqCpaFBvBhi3lEM6tJa
	 Xp5WknsfCdsYoT+0jTeoBmSj5E4Pe0fbNPksNX5rt98QxrHZ4aDHOLxqKRUjKJjZv9gbi
	 np4Hyw1/+9D7NuMUlePxG9n6L1A4wvKORRFFPxrWLbCH9D3q/3JQfR4sabwGHH2vtRnwM
	 LghyzL+TfoybgREHtViAKp3jOFDMkvR0EUDwKVwHvm1zOPVrPsW+10YFXazO7lHeJf5vs
	 aRg/6wuNuMsCnEm8atzXxu3fIpeKaKIsKzarkVjb7kxXlm5hKoVsxMo05F4sYX2V+NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAsxqbwW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 651F0606A31A;
	Fri, 11 Dec 2026 15:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAsxqbwW
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 34D2B1F01562;
	Fri, 11 Dec 2026 15:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002366;
	bh=Qgs61bF5MHOS9XGExwcwXjK+aQ/dhjwAGScOvqsQK70=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YAsxqbwWNoWGacmGxXiG9zvQ2S2dcC110gSXs7CX9g3aGv5yvKGRX9Jo7bmR4k/26
	 1RFfcuKgNcr9FAEXXM5xzkdWKmuiz2XDS+AQUIg9M+MsjCGUeb1srLx70Lb5s9WxnW
	 W+7bdyqJG6K/sdAYN0H3XJsoxIEitvvfUtOWQ6zr41GGN6AqACbqexn0JK8hvzKYLO
	 ZBGtrQ02FrikSCYzejJonmfMwNoDRotb22Lz7UOzCvP3EYD7mUG23Sbu9Vnyz8wFCd
	 8zRVZMvO0gyI/pcZexYuKe10hG7fR9BxK0HZZNWPh97hJMGf/s8kInT0izErAuJx5q
	 TUrYxuxyO2yvA==
Date: Fri, 11 Dec 2026 16:19:22 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: firmware: Add Seca SCM compatible
Message-ID: <zp6nghvokuafihwiifdlsjyubnbx3nwnt63pmiuwu26a2huryn@rmjlaq4sx5jo>
References: <80dec38b30da490c8c7a2d0e9c03c9acaae0b8ad.1795517637.git.yadu.mg@oss.qualcomm.com>
 <abvsh5zal62capll2z2yy725byzvetgkhr5kxwrd6ys75ea3xw@mk5ikmaornww>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <abvsh5zal62capll2z2yy725byzvetgkhr5kxwrd6ys75ea3xw@mk5ikmaornww>

On Fri, Dec 11, 2026 at 04:17:01PM +0100, Bartosz Golaszewski wrote:
> On Tue, Nov 24, 2026 at 04:23:57PM +0530, Yadu M G wrote:
> > Add qcom,scm-seca compatible string for the secure channel manager
> > in Qualcomm Seca SoC.
> > 
> > Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> > ---
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Sorry, got confused by the versions, this is not the one I wanted to
respond ti.

-ETOOMANYEMAILS

Bart
