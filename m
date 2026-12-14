Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259166;
	b=0jjpULwZidPZC0ngfAgYhwHIFDL6ybhYu8MiRbGJMCS+ykFpQJq40OnGr5DDTmF2nB8c
	 hWDeA7UhjnDXjmbiEPxolvlSmy3bC8e3KwmXYEox6MUl8A19miAQiAqOshnYIhWSfgT70
	 mQH4P9X1Exaq7HOQbMI+UouO/dcNFTSbvIMrZ5Y1Bq84rulw+q6yP4ZC8jsVIuhUVrOHU
	 2YoifngIJNIbehs2LLR85YQ7V63TdpBjX/9WU5XxqAFGOW2/EoUo9tgqQycA9j9N5tZp5
	 MWVT62cjW76hKOZiiLvt/x5UKYMqSkP3D7LzIv4XAfmnTvTBnjDrjrWIecUXxgK/f1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259166;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vkzb8aZvk82gpPtG5qLUowWJHz1sVTrXWHqKR7Thogc=;
	b=Si5jFvUX9NClbhU39seuY19fri4jFWf+VObdtkUkzXiMFYaeA05UbNB+rlzUG8IWRqoA
	 ZBviW2Sh8LNTnfjWxEKRpyMw3vU1BddwnpK2pxWVrsrgT0j6IiQTC1yu19hh/ZjOYZeBx
	 8ozehLRev9vylVD14v3LWuUiRpqVQKGMgqXCjpDceZ/Iew1FXxF7kP+LD8oFmSB00Wk+6
	 jdLoXlJG7xErVubbBqyrUjcTQwHL461sygg4hQfd4H6/0pcIbywf8OM6MFXHt464hcFlv
	 HYXROWUPBiVLRcRyWgh+lxzq4llbs6qLKcuNCIeqli8MFvtpXR5HVBlS6iKzMh0/lwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzMnocRy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 90151606A6AC;
	Mon, 14 Dec 2026 14:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzMnocRy
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5C02A1F00936;
	Mon, 14 Dec 2026 14:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259166;
	bh=Vkzb8aZvk82gpPtG5qLUowWJHz1sVTrXWHqKR7Thogc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hzMnocRyeuJrvm+O5pGS9jBhdMH6XX+5OHNT7ROxsFbFHQOQL/zHbv53GcfsZwZiA
	 b+IIole32uwXKe3bqkAXsnlhxVZQtN7rr41XUVCsqU0fsR1Z6fYr4Y4h02cJV3554H
	 0tJN9KhLlDnS+tRyZNYeNkOU1B+T2/lYVc/2Z5TKqkRLGfItfTpJKddJ7W+R2L032s
	 Cdn0f2bGudXjE2/VE/2Cdy9ceMWYjKbAFnJ0iOxd/l6TKDDE+CSbG2YQ5BqhMAM47I
	 omztwM5VsFKemtopo1mP2jpRxzuwSedkvVKtuGgQlrwtP4ki6pZIejmGsBfPamW/0h
	 NFaNYtdZ/aVkQ==
Date: Mon, 14 Dec 2026 15:39:22 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Conor Dooley <conor@kernel.org>
Cc: Conor Dooley <conor.dooley@microchip.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: cache: qcom,llcc: document the LLCC on
 Seca
Message-ID: <a52egift2zuaupzqrqcq4vi2cujbtxjn2wojcvdw4caccsw742@bn7veu7ugamy>
References: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
 <20261130-seca-llcc-v1-1-c44750b05f34@oss.qualcomm.com>
 <179630630797.127483.15554865989425074560.b4-reply@b4>
 <20261203-famished-tacking-2be5db6a412c@wendy>
 <ryrn4oiarck6uqnbp3kmft56apkekfe4ik5ybokmh5cpozojqx@7iotxgl2izxs>
 <20261214-rethink-backpedal-79f090cbb22f@spud>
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
In-Reply-To: <20261214-rethink-backpedal-79f090cbb22f@spud>

On Mon, Dec 14, 2026 at 02:32:36PM +0000, Conor Dooley wrote:
> On Mon, Dec 14, 2026 at 10:53:03AM +0100, Bartosz Golaszewski wrote:
> > On Thu, Dec 03, 2026 at 02:12:51PM +0000, Conor Dooley wrote:
> > > On Thu, Dec 03, 2026 at 02:58:27PM +0100, Krzysztof Kozlowski wrote:
> > > > On 2026-11-30 16:25 +0100, Bartosz Golaszewski wrote:
> > > > > The LLCC on Qualcomm Seca has eight banks and the broadcast OR and AND
> > > > > regions, the register layout already described for X1E80100. Add the
> > > > > compatible to that list.
> > > > > 
> > > > > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > > > > ---
> > > > >  Documentation/devicetree/bindings/cache/qcom,llcc.yaml | 2 ++
> > > > >  1 file changed, 2 insertions(+)
> > > > > 
> > > > 
> > > > Please organize your patches per patchsets targetting the same
> > > > subsystem. This is qcom-soc, so should not be sent separately from other
> > > > qcom-soc patches.
> > > 
> > > As far as I can tell, it may as well be qcom-soc. Since the cache subdir
> > > was made, I reached out about the qcom llcc stuff but was ignored.
> > > I decided that I didn't care since the driver was in soc and going to
> > > stay in soc because it didn't match the role of the drivers in the cache
> > > subdir, and this stuff going with the user was more straightforward than
> > > splitting it.
> > > 
> > 
> > Hi!
> > 
> > Sorry but I'm not exactly sure what I should do about this series.
> > Bjorn: do you mind this kind of split or will you take it with an Ack
> > from DT maintainers?
> 
> In case it wasn't clear, I have no problem with it going through
> qcom-soc with the driver.

Would you mind leaving an Ack then? :)

Bart
