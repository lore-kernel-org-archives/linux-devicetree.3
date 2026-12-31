Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798760760;
	b=2ncLOuO7qJuvGN35T5cLUIRhEVOKP9y7RO+uTiDwYG75xpprS5sfJGdidB45gbmQiwsj
	 NYD0jNmvy+exnmZrW2kTVFjWTrYnZVZI6GCspE6vnLn+DLG105fz3DpXou4WK3cHKRh2n
	 MpTV0vBwBj0D48iZDcvVfNxUR0WR2kCDS2atbVMW2LpsAbpelL+Iae66BZVxRaaS/6hiS
	 I6yWhR38HQOTPZGRkCESWQb8HdXTt8GJziYHoAlIvsOyeiOxksfydVWC6CrSId5dg+aVz
	 D/F7z0r5TUreT/rfOqOZg8xdibS+IdLo1EmA6D2cWEhiRujEJPiCGFuB4w56+OgdaQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760760;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HjmdfOGr1I+JlhIcrggZPw/anrdHPfLApNpP6bfuw3M=;
	b=rkI5VzAYDEAx0LFYkDItHNdxup46TvkwsiEbDfN/7ZdRV2VdQwhezPmi9lA1/49CyNcR
	 aHbHWJR/zQzEjRh7FmidE3TpdwJGANa5WmqQKuFILRNXiiKGJf6iK/UfLagJRUVzF6c7c
	 WjYoWSnbsAE3h3VMlVW/EJm5zIhDiXEMjHjnSka/wMbY7lWkXb4iJEO/ZdatT38H9s1Z2
	 yNDQY2NZRhuODfvSNE/84oBZdh2WMnPhLzVJs9OxbdcGBdBAJTLeycqQTXZolVaWETm6A
	 98S4K7bz90RqnrMw6sjBP36ybuSWsXinZB3PiiGFQpPWNTO3EJMXG31QMTmfH+4X7+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcGZToff;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289FE606A31F;
	Thu, 31 Dec 2026 23:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcGZToff
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798760760;
	b=NmKLHUH2zA7UZWKUhS3PK62OwC+oVLH4102Pgp3GebhGt5EdoC03Gf0G1HHYVYi9iis9
	 /jBInJ1pmpBoHs21jm3mhPg46xWBSoU5SGIz2ZlA4yYCqDP3qeh2fsRBhDS8eIWaMKNEd
	 MXzfhiw/Nv2/dM1Rs3YdLdnJb73w9gKyu6UL3rhY5XNimCfJGXaS8BVtEbeU87gLxVTwe
	 8OIOF7PNOwIYDOPxxIlV9ScXchlIoExeD/5IrbGSHBTCYISSFeYZJAzR1XJAlHqgcW1Co
	 9u54zKKAOt95eIxSeHMQLylhJheFh5xl4nAK6jLRkruBQ7p0by192bXj9emKMUWcsPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798760760;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HjmdfOGr1I+JlhIcrggZPw/anrdHPfLApNpP6bfuw3M=;
	b=PjQH54aUsdMVlzWOUT7yYmyJTRAiAqGv+ycyWX3jOdWKLnXngNyEBwsa3Aopa/a2Vsxy
	 6emanvA2E+p0ShLpzujKzT76HLv3sONR2LJnNoBPrIBHsBVDR9ijmRSMFi9HXyrmUD8zM
	 Z8FCKHYj8WJSiJHs5fXgimsx8fUcT7G9oWQLFnV81LVMbqFsOnRRZAE5D93qpyhl2Fbdt
	 0e9k6GDDStPjq6crmtom6zXkHSd9hLdqxcdxNVrh2X7me+8TZpUCxvxJzBFNpagykgFSZ
	 es0l5u6mxIIRdZJ3ikekztYgsLXML11VGno0aELZDgK8b5nwCWzsfMKrbDlKrLqO6/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77A721F000C4;
	Thu, 31 Dec 2026 23:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798760759;
	bh=HjmdfOGr1I+JlhIcrggZPw/anrdHPfLApNpP6bfuw3M=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=EcGZTofftomAUzR5MXmNmjBgTVijb/wYKjTN8Cl7PKGiSyLQoBBZwmkm10iuxdFAv
	 VubZzxzFNoSHfC+w8duj+TKuQOHxeHvHlvgAWw42awUBTIlXOUzbAfvDlFTQmkxkSv
	 xkTOAKMDVdP40N/qqQ3Ovul3DZxHksyr39NkygqKWO4Gj8lUainR7pC84/4RKFKRVF
	 zd/UQHMyqzpn78Z505jYTXVJhx2D3A/tsmkZLCpq7JGGM37diBsrRvpUOkq4PJxZeS
	 aImIN30I4j7jTzEmjeF1bruoSTsyUC9/mZsg7hwZG4WqBI8LkqG0GlD7G3pB2hyhEq
	 Gy6jhi+laU7jQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C9BD054F36;
	Thu, 31 Dec 2026 23:45:58 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Subject: [PATCH 0/3] arm64: dts: qcom: Fill missing NFC compatibles
Date: Fri, 01 Jan 2027 00:45:49 +0100
Message-Id: <20270101-full-compatible-v1-0-346f70ac4091@ixit.cz>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDVphRJXEYtqp4zUT1pEIu6uW
 H6L9y4I6AkD1MkFHg8KtMwRIk1AD2rukZGJhoxnJRdcMLs7x/QyrWqjziGrDEpphckLJSFWq0d
 L53ds2t9h70bU27uB+34AdQEWRHMAAAA=
X-Change-ID: 20270101-full-compatible-8de66f1d45a6
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Jami Kettunen <jami.kettunen@somainline.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Marijn Suijten <marijn.suijten@somainline.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=685; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=u0u6HnlOO3MXoy4zmdhlzWDlwmafHpyVwKavYxyya3Q=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrNuk1XTPNaXlT6JxZ5+4dM3OJkvGvTZwhl99VK
 TfpiasLkyuJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCazbpNQAKCRBgAj/E00kg
 cvG2EACzILH5Nzc0URqxGNNl3AUbIuUeS8j9IwV5xSehlsUx5w5jjRWOTlZLII+ar+kETtyfgUB
 DxEVYGAjt6V4mN5f2MgamjOkI6KpJrRK3Vv6aPYaOrp0b6Lw4xbCobreUps5/siEWuYUl2/sT8d
 wDuKnvDb3rmlmcPH1p1qL6WfrNOwLZgHx0LVVoL8j/ziKQmzjq+Cc/oWNMvWgpfgP/ZtnGUh5Mw
 eJdBWKP4c0zpuGCbUjTupxXlKIKk12xYkS9gnUSsSPfFCOok3zY2wndZ0X87KyQYMsJLjRC8CB6
 nRlLqMXAmkOeSbox6Q5ERxWfaevZcsquglM5DTaQYTq7yWBbdCyGx1DDVjhaRdoR0liilGCbaUV
 PojQe0vabk8KiNmi6q+8aTepT9ooHD61fFzoNEovZdWRD9V/CChk4cWVQBUpIQ6mEhdrdTzN3NH
 F9iePXRFsy0nqVU3frlaDbzrrNjVG8YPfnTj21ghtmiAS7NcV2J82+ysMj4igQJNs9ljKkWsYiz
 UvR3Gs5ep5Nu1WNG1L7jFl+vyV3Np3XWQItLuTVBUACiq1KM7SH1mRGiwnUgxQVR/t57bwxIGtr
 QWwD2uPJI4Wb/NjWWqTrao0xE9Uz0AoioMN2Y1KF9SC8w1IYS8Do9VTMcFxheaggxFMJezB1KQ6
 OUn1CNfVOxLygbA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

Signed-off-by: David Heidelberg <david@ixit.cz>
---
David Heidelberg (3):
      arm64: dts: qcom: msm8998-oneplus: Complete NFC compatible
      arm64: dts: qcom: sm8250-sony-xperia: NFC uses PN557
      arm64: dts: qcom: sm8150-kumano: Complete NFC compatible

 arch/arm64/boot/dts/qcom/msm8998-oneplus-common.dtsi    | 3 ++-
 arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano.dtsi | 3 ++-
 arch/arm64/boot/dts/qcom/sm8250-sony-xperia-edo.dtsi    | 3 ++-
 3 files changed, 6 insertions(+), 3 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270101-full-compatible-8de66f1d45a6

Best regards,
--  
David Heidelberg <david@ixit.cz>


