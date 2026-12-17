Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504223;
	b=ELV7WEFMn31bCXMvzgvWTd1r76LT7MceK+BlXRzClVyLl2Z6/BkeqLi5r5jzOOmC4Rbw
	 0N937L6sZJ2u9BNUyn0h83TkT1MFWYkEIrXZ9mxEh9X5Ib4gIqai6n+mOQpjrP3/F8DtN
	 R5TS4CTShcZaM7tv966ZGbGNjHD86IHNL44ACVaPmZKb12SF9BmoZbDgDT07JOTbkAo/k
	 C18C+2BwKar/2+D677ArSOVzB9YPM6goYjnTajPVvIYwLQOUDJS5jKX5cx7T4Fxu/A2cI
	 UjL3ZnVozRW1EcWdYmLg9gWiwpF/0vX/ZfoDPsIcVucI9+swP5paCIx73YqZI2y0AGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504223;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=DrNizZHzpyUsmhWgxiEPWtp0jpE4q+BZQyBzd2V6NZg=;
	b=P879Wf5mm0wQcTQ0rFNNnwejEoYbyFH47GFYH2Koib6WpZVyfotRQPRipvMRZpaHrCDe
	 2/lMffczcUpf9pr2kCxLJ4RQC1C5R9nakJkXys0xw8In0gjwmPw+JQ6QsRxSceg7V/mC6
	 XnGBfobUWVkXqsWJQQalfBozJO0ErS2qaFLgng3ICyTIxbhqr/xuSZ1+J4e1Aph2M5/4a
	 lzNlWU1wHOlAzJKzIh17HGLCSYApmyOY01Co2wkNxBkK/OIWgO0M0btQqlvYWGDS4dXj4
	 ++QxDPxyOV7ow/nmdWZ9UOsMXr3VvVqcX5d6y0dZMbUsqIHx7AVgvrczIBEXl5l4hxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyTqxRUg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB34606A31D;
	Thu, 17 Dec 2026 10:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyTqxRUg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 746131F01564;
	Thu, 17 Dec 2026 10:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504222;
	bh=DrNizZHzpyUsmhWgxiEPWtp0jpE4q+BZQyBzd2V6NZg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dyTqxRUgOdVWAUq0lz3aFmAj5oq7Z/WLT5ZlMB/nRjiG6ZEn8H7FoHkW7xAY/PBkS
	 17TZYuZbaHorQBBBs4AwV++GrCeTxpleoR6Z4j3z45Zsb0utgdr3BxHCq/arrPGR9R
	 c7m9AqkWiHubhEcshwYZVmxmDi5w97+4VO1vhvYlFnZs0kv/T87tZgoZJZN42/FvVL
	 7Bd7TRjNLmn0+mFQkF9OQezPibCkrgD/fW6JmFJK4dGcRue/Ra09bs3sgrZt4OvsvM
	 ZEoRV7RXTKOEvPECjHD04dPYcNmSeZR4MSfkMzSak/Cy+JP3szGEr17Hg3VSCaJRS5
	 30Hf0XZ3xSGkA==
Date: Thu, 17 Dec 2026 11:43:35 +0100
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, nitin.rawat@oss.qualcomm.com
Subject: Re: [PATCH v2] arm64: dts: qcom: mahua-qcb: Enable UFS
Message-ID: <4nspj7boilqsyc5pe5fyeu3z462yaid2sqb322a3jacd6z5cbl@hy6qpwhv3bej>
References: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>

On Mon, Nov 30, 2026 at 07:41:52PM +0530, Pradeep P V K wrote:
> Mahua reuses the Glymur UFS configuration without any changes.
> Move the UFS controller and UFS PHY nodes from glymur-qcb.dts to
> glymur-qcb.dtsi so they can be shared by both Glymur and Mahua QCB
> platforms. Also update the UFS PHY handle for the symbol clocks in
> the GCC node.
> 
> Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
