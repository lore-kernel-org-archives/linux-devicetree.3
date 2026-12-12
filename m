Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797057692;
	b=lRj0h3HodbLUVsJV+GgDSMykXcD3KDhd7/UKmyb601z9GaaZMRHbM/FmrT103De9n0lY
	 KhHBlGbur6G31qqnBwtzIq4xZh+Fu1sKQbSSDDGknqcvXRQL3T/1UiiBGRg7LHQ4SbY15
	 jPJKBX9Nu3jbUYAwioSIYestjvpUvg9jDdzmKSOfSv0GajT6M3qKuZM0xkjCum9F6l/oL
	 T3vpEyFmvQ/J9thm7i4YakDazBkzw1j4djiLiSIJE3h5LfG+kAnPup2LP26jusn4VtBXQ
	 gyPzLzCSt/SkCIkrWfpEtNJEUJ6uuSrh+fQ2QfX7bSUI9ncbIojvBPT9B/7qLWESwPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057692;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=bF9o99c+NNyfRyLZCpwFf4O/XJAuEuuKqZLOSEKKWME=;
	b=fWMut+wVrNncUcncd+M2ZRzgu8bAh4mlZecAM3JVqe9YvVnjX72lDPE+T5AENbuRrn0X
	 G605mlba+YHEOHMbtbvuK9ulLSr+nGPgwyfRNVeLKGRLS0b8LN28sjagLaEoqcshKopcI
	 WWvucvAYXlUISwuTM4cPtc3MAyHTcdoKKwKqDqLoP77IjunL1sm7MmaOZz4s8z4janCjm
	 rRN0ceslV2PoAWDJm3u7kZ+pTfow9UY9OG9xF7dup+fZKSEorxRbEBJpuBhME/H4nBXfh
	 mzT5zKxArpb5hkoUnhsIly5v49OCQW30GAndgnqc4iVaj2kkDUN98GM42NbvWNTkwIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3bwTmyX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C5C606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 06:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3bwTmyX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797057692;
	b=3PviIZgXIioKofck/i8NLTzN9NZ6cP/nErf9U5eOHyNtGf/A17zSrKFWB+gNK9bPvk7s
	 BR1T6GdvyjN17rT3tDjkVjBN7xHJn266owJOmrrAoXSKm84yMSUe8JrsESkXnY7/pY69a
	 R/AOw+4p7pLfageF0NEmxF4NMh7IPBjohRo4o22RQCkiufFPMYuQaSjWPLaFtnIGkNoUu
	 B4nWVJMWLKOfAq9UBQ0TDyG/a7qa/vEdZNSMJS1DkgQcFtPwXNfDbSOOQUpHI3Kt5hTGh
	 jjPFTPFQZNT/HTnoo/UrO9tDjOMdLGrM/B2dhYNQls3p9eb93divkxBoK9MUVdjpSuA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797057692;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=bF9o99c+NNyfRyLZCpwFf4O/XJAuEuuKqZLOSEKKWME=;
	b=yaGMlaLbRoebZZOtoMsxxOvosERSApoVOkKu/1NCESuRCX0cplIiOvPXWzH2cW46rKxb
	 tI72VTHyQIDPCezUK2yxt9piUnyLnHUHj1igdOMS+TSwOt1YFRWDBIlP3Huiu7UniuXxi
	 cHaZlaotc74uGtS/H9QhQne4qb3vNfu01jy+++j9Dh/jWwf5ocjfzD5g/CL/3aNr0WZ+Y
	 OjwEYyXv5Hc3h9yyXaxUPuve77NhS8q/3jNAOcJkqc2GScS2sjzt2o4ActdJzxNGyK2FC
	 j/+sF66iXELIoDZ0jN48mxWj6rgyn7q5uvw/GZHzivH4PIYmDvPWvFb5VGBjxtFffWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B911D1F01564;
	Sat, 12 Dec 2026 06:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057692;
	bh=bF9o99c+NNyfRyLZCpwFf4O/XJAuEuuKqZLOSEKKWME=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=m3bwTmyX0PvIBcOfAUR68TfWIBgL9fd7iMK+6y7vz4GhzKBfM+aFJ8rTAZGm7A+Mx
	 joK/7VFiZATImrPsWbDkYViPrway9ZRQIjbIKK8axIBJAG9KIvlwDCEMvxvMcjogfp
	 +b7WlSr09QvzBtzgyJsrAmud2pIVXC4/EKaSkL5FmKEcCFBUY60ZrhmHgAcGUNI/Y9
	 zHQZKVUmbN/0vldtY/LrHzFshgALDfljSN8kojFk0+/tJd4W9hm/ALrq4Q7RuhtIVk
	 6Ww7z1nADUPqZGk+yMWK3yI55Vr3yJ3hpI/NjNRMqqnbgEztXpSkwqCiz3obv818XT
	 REhSls4TZU83Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 32F5B52CDC;
	Sat, 12 Dec 2026 06:41:31 +0000 (UTC)
From: Shashwath via B4 Relay <devnull+shashwath.manjunath.gmail.com@kernel.org>
Subject: [PATCH 0/2] EDITME: cover title for b4/n94ap-dts
Date: Fri, 11 Dec 2026 22:41:25 -0800
Message-Id: <20261211-b4-n94ap-dts-v1-0-cba70d523765@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBBA0avIrB1wQgi0VykuYjJpp4tUMipC8
 O5Gu3yL/ysoF2GFZ1eh8CYqv9xAfQfh4/ObUWIzmME4MkQ4WcwP62eMi6JNQ3DkYrLGQ0vmwkn
 2e/ca/9Z1+nJYrgccxwmHIXYbcAAAAA==
X-Change-ID: 20261211-b4-n94ap-dts-4f0c616df42a
To: conor+dt@kernel.org, robh@kernel.org, krzk+dt@kernel.org
Cc: Shashwath <shashwath.manjunath@gmail.com>, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797057690; l=648;
 i=shashwath.manjunath@gmail.com; s=20261212; h=from:subject:message-id;
 bh=hC84mPT6A7pJGl5INR3/8aeVW4GUAnH7/gbDfBp2Ryw=;
 b=eTMgbOdKZUCj3R2bA0XdBa7A/Wvc6AZZKklFCOIV+s4Nt9KcbKjT71qyjHXTv7up84xjDQvKz
 BgmXrcDd7d4A330NsoZaWXl0QaZ9/DSZFgWvACZW6tqKE8GrVBFbOFx
X-Developer-Key: i=shashwath.manjunath@gmail.com; a=ed25519;
 pk=OqQm/YEIYLuONoRtwHHf3VSE6Jg4wn21ww0OWzg6Wgg=
X-Endpoint-Received: by B4 Relay for shashwath.manjunath@gmail.com/20261212
 with auth_id=1852
X-Original-From: Shashwath <shashwath.manjunath@gmail.com>
Reply-To: shashwath.manjunath@gmail.com

Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>
---
Shashwath (2):
      ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X) device tree
      dt-bindings: interrupt-controller: Add Apple AIC1 binding and Makefile

 .../bindings/interrupt-controller/apple,aic1.yaml  |  67 ++
 arch/arm/boot/dts/apple/Makefile                   |   1 +
 arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts      | 801 +++++++++++++++++++++
 3 files changed, 869 insertions(+)
---
base-commit: adc218676eef25575469234709c2d87185ca223a
change-id: 20261211-b4-n94ap-dts-4f0c616df42a

Best regards,
--  
Shashwath <shashwath.manjunath@gmail.com>


