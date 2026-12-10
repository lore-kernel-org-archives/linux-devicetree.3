Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872321;
	b=aAkikKjim3v3E8U2/H17jhvo6q6Vp8zatf4rA5Lj+OKBtY/L66Mz0rnP6GmmEmcpDBoG
	 JpQ2fSpYewPf/7XEGsNzvRHORbbRsu0vnoJGRhzUy8R2p/GyYMMwBcck5b4Gl+z59dE5Y
	 sW+5OyaFVFUUeepBGVGB4PQXukDv5lbboGL62AnEGmPgS0wFXOOLd12nXjNwg8vO4CPhQ
	 CwSHA8n+RBcsHnkIElihHSYZLClcjD0T71tcmbMPGywSD2bLVxoRdj8D4fPdOV+JBj/XS
	 WIHX3+jVuaARZ37QHy/j3BtKfWuXWtYLGemJT/+goxOvO+XZK0/byDDeaqmccXiPh7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872321;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z0QvmpqhI3EHgZk22riTJqLySOB/aRNnDuYmWmWQfEA=;
	b=wK79sF2EAj9xjrXypJNt+OYlJfQXwSWBA0vL15KrTSRC6TcAsquOqfnQP3AEputNciT2
	 ulBx4orR6vPz7a/19mRUAAQG64RHIxgQpzxFSFKIZb32X6EVTFx2zt0r0LjPpae9RTsLh
	 256cgTDQORHVFqXLBaJVgTutvoNj/WCYpJqyToA3S1dtfO3EjbCZoxjfrMtbJVerFiaHf
	 gyqJY9UGTN5wrO80b8PXBOrwxlLtCVd5yvqBJrLoOYDVaEvYPMMnEk1SZNSVFrdS9V2Ya
	 KF6BSWIagnbO1hnuqzT6nJMLbE5CFz5HWpLxPUEDUKisjOGCkfHlE3DzL9JT2bu9ovg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRHA35HO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CF8606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRHA35HO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 845ED1F00936;
	Thu, 10 Dec 2026 03:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872321;
	bh=z0QvmpqhI3EHgZk22riTJqLySOB/aRNnDuYmWmWQfEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IRHA35HONJMpI98CLL0EW0erbMdzs6mWEsoRN21ndXTg8zUyN0tXti5JAT61h4/rf
	 y3llUo44MfKorp80ub5ULZn7NpxFkKBooj9+6x0fXTkJrUn1L80MJlH3RCKT8ODXKW
	 ZOtaV427G+wZwIOzeQeXvsOBjj4ITXaiUwBVx8vtMmxKJ+uKNJjlOLuRzh6oiLuVjt
	 pL6OlTGVBkGC4ZQb/K/CWrnD+d0yccRpORtAK3X7OOa3+TccSBqY5zoG0t8+Nm1kPv
	 gVOVdz2HBeqdR1GY9skjoJPE29AGVs+je0zEBAzS4+xg7zdIWiG48swSfNUbv1IC2C
	 er7TCGyRlGwSA==
Message-ID: <sashiko-outbox-260049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] soc: qcom: socinfo: Correct SoC ID for Nord
 SA8797P
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210030358.754233-2-shengchao.guo@oss.qualcomm.com>
References: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
 <20261210030358.754233-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 03:12:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] soc: qcom: socinfo: missing Fixes trailer on SA8797P SoC ID fix
--

commit d5a1adddb7d646203b1acb7cee23aa366c99617c
Author: Shawn Guo <shengchao.guo@oss.qualcomm.com>

> soc: qcom: socinfo: Correct SoC ID for Nord SA8797P
>
> SoC ID 690 was added as SA8797P, but per Qualcomm chip info that ID
> belongs to the QAM8797P/QAM8397P Snapdragon Ride module SKUs of the
> Nord (NordAU) SoC. SA8797P itself is the default chip info variant of
> the family with ID 648. As a result, boards with these modules report
> a misleading "SA8797P" as machine in /sys/devices/soc0.
>
> Correct QCOM_ID_SA8797P to 648 and add QCOM_ID_QAM8797P for 690. As
> ID 690 is shared by both QAM8797P and QAM8397P, name it "QAM8x97P" to
> cover both.
>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

[Severity: Low]
This fixes an erroneous SA8797P SoC ID mapping that causes affected boards
to report the wrong machine name in /sys/devices/soc0.  Should this include:

  Fixes: b0bc160c311a ("soc: qcom: socinfo: Add SoC ID for Nord SA8797P")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210030358.7542=
33-1-shengchao.guo@oss.qualcomm.com?part=3D1
