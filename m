Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241988;
	b=hUFVRJCQDuCxR2j2TtcTEOl4MGkQ4hFdRZZGkdIUbF1lbH5kwr6MoC5aD2Z5UjBY0XiK
	 5DV4RmZn9DWF18MH6RvtwHqzCOkSjStp6GDjPZg7AwARPcJ0kd5Ujr5rK5vOL6FD6Iy/d
	 KeJsXsaEea7HzO9Dcj0rK599k2xjRkWfQ7h9xsLu7aJTz1uMBqCS/G3Pwq03FEdbWxFBV
	 9ZnAK9kKDbx49OgXFALyptjnPd7D8GKv63bQw4D5zjNLSvpFEFFn4HBjcRyAg4zTwOjny
	 yZjeY6mn7so15POAPkflP4fw4m4r/wQWQaekeYUON2pXGiMgxWXNejJZnHYPCOorOzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241988;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nn2DJWcbOAQYL8JN64yzbi7bOADoJ7VnQUW/3GyaoAA=;
	b=vIBehBZcVgOMdNqozFe8YJKzTd6ZmH6DeuMXG9ABI+vQNWNsSBO0X3KwUaG7xJlS6dPN
	 HQoucCvLBm5lrdHVc2exzEE3ypdq3tqoRIO4kla5nxbfJl/yFcl4ZQ9MBz4eRUbMEdt2Q
	 /7nqP8BXhpbPiJP34/08SrZ5dHE1TMIKJrRAqfILgBsXX15aPTqLj8y9Ob5fXZrdkTCcI
	 RPvuXIo76Eh4dujZhMuPBcbdsMCnbZp1lDqdjlVYHuP6a5x3yS4rnI3/Q1R5rfwNlFG5M
	 6v80Fo+HYC8tgVzZp5xvRz2bBBmXR1jkTx28Wm0e8lU4CloculHl+AK8sILtO0PT3qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leEdDOt7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1C00B606A31D;
	Mon, 14 Dec 2026 09:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leEdDOt7
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C4BF61F00936;
	Mon, 14 Dec 2026 09:53:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241987;
	bh=nn2DJWcbOAQYL8JN64yzbi7bOADoJ7VnQUW/3GyaoAA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=leEdDOt7YtdhvCnwmZE5UcXXoJh9m7jJnh+95CFFs3jI4Uzex/5MPURS4vglo4UxD
	 Z69sHO/UjHTH6Qjm0gbGx0DgB8T1A8PLBnZpdJ816sAqRcXEdhAkMWUkewXQ/BaHqn
	 GjrTSDvec6fwt00wvPTI8N2nsPA2jn+p2xEZm2KygJGMYOd37Zw/x+kBUjxaVs2RLS
	 RTQrn0RF8kwEcmX8gNxwbfn/QEU8IGfO+NCx1hOZs//4lwWY42T7G4PZncfA/6R/2p
	 cd75txQQOhAGU4Y/wGvvYqkafy2uCtu+CiWMZJlO7G+0Cgtnu8tplPWdecJZgOxK+Y
	 NIa108QAZ2G7Q==
Date: Mon, 14 Dec 2026 10:53:03 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Conor Dooley <conor.dooley@microchip.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Conor Dooley <conor@kernel.org>, 
	Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: cache: qcom,llcc: document the LLCC on
 Seca
Message-ID: <ryrn4oiarck6uqnbp3kmft56apkekfe4ik5ybokmh5cpozojqx@7iotxgl2izxs>
References: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
 <20261130-seca-llcc-v1-1-c44750b05f34@oss.qualcomm.com>
 <179630630797.127483.15554865989425074560.b4-reply@b4>
 <20261203-famished-tacking-2be5db6a412c@wendy>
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
In-Reply-To: <20261203-famished-tacking-2be5db6a412c@wendy>

On Thu, Dec 03, 2026 at 02:12:51PM +0000, Conor Dooley wrote:
> On Thu, Dec 03, 2026 at 02:58:27PM +0100, Krzysztof Kozlowski wrote:
> > On 2026-11-30 16:25 +0100, Bartosz Golaszewski wrote:
> > > The LLCC on Qualcomm Seca has eight banks and the broadcast OR and AND
> > > regions, the register layout already described for X1E80100. Add the
> > > compatible to that list.
> > > 
> > > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > > ---
> > >  Documentation/devicetree/bindings/cache/qcom,llcc.yaml | 2 ++
> > >  1 file changed, 2 insertions(+)
> > > 
> > 
> > Please organize your patches per patchsets targetting the same
> > subsystem. This is qcom-soc, so should not be sent separately from other
> > qcom-soc patches.
> 
> As far as I can tell, it may as well be qcom-soc. Since the cache subdir
> was made, I reached out about the qcom llcc stuff but was ignored.
> I decided that I didn't care since the driver was in soc and going to
> stay in soc because it didn't match the role of the drivers in the cache
> subdir, and this stuff going with the user was more straightforward than
> splitting it.
> 

Hi!

Sorry but I'm not exactly sure what I should do about this series.
Bjorn: do you mind this kind of split or will you take it with an Ack
from DT maintainers?

Thanks,
Bartosz
