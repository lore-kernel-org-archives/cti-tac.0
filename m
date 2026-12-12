Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797109904;
	b=swiSS3Y5b4t0lG2541hghqqX0lGNatkHOoRYotD2PdggGOzPVFTWqbkzAjhWpQn+Czem
	 +sgyz8qwzPDwWlj7JcAF9kVP6WxLFkBp7Qc16Wq9C9N0ev6mlLN6xgodeE3S9CKRvY004
	 IsjnP+F/h1Hp69UpU1Yqb+KHny0fjAOw/2GGcKh6LRUZ7goIaJ9NxRY774fCtxMPkaqsU
	 62InxdTvOtPyfjgt4zPYjqnNbDSIeyR6rDjxk8V1KI/9H0IL/BbtECj0U5sbrIOVqjHBl
	 qhzn649h2t+NdK+NhNXcEYsZmNfWitXD0SAQIUE7KwY7876EfH5Guibs1kr8Lxq5BmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109904;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=+1vQozU1CO7ynXNw+4z9E20HBP3YcS2uWTBzodksTeA=;
	b=TTErBsFaV51VpAGGCZbs7yibjdupwKuHtuJ0k5YgHTzU2vGBh9GiTf3jTFq/uK57k24N
	 Ez7BBkiz+LfEXEExElPRvR7J+/QXHzCv8y63vOu1s+9vRzn4PklPJU5Z2ZU2TIK8EdySX
	 n6Q/LRaJeijr0aYzSht48AXTLjD7DGfwdjOalZ/JuGej+Or57Fsqy1OJVKEcAoHBrmFoZ
	 L+larmL/J9m9y95Jya/uy+hUW9zV3vn/SJGP2FWFIaElJJRCRCoEpZWdxrQQwczGdvQ9i
	 pTj+BEhzwbfD8/9BC6zm3I00SZNz4ewOMx4gDl3MaxPEDRjw1VahBaocfCX6Y/fqqsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CgdqJtNB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.138
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884B4606A31D
	for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 21:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CgdqJtNB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A58980DC5
	for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 21:11:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -3.149
X-Spam-Level:
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YeNKVYXxQsEY for <cti-tac@lists.linuxfoundation.org>;
 Sat, 12 Dec 2026 21:11:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D6D3680C8E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797109903;
	b=GT/+AfgOeJhUm3ysR2674nHmJ4Xf55cS8jCt4cr0R8cQzXYj4PWz6XwZ0+5i+oDL14bD
	 6qwpgX1m1nRensk3vdjP/jIIsiGixLo3JZB0Fz+ih+mPjKuMWIb+foRpx80F++fasr5oi
	 kG7MegOJfAmJsJ9jK0Y5UcY+NlbWS2HAR2HEczSOdRBZpdUHa70kiplp+kRelldBMM9QA
	 N74LnzOd8OI79k+rumBkUe/Wz+kXLTt5aS7YI4Np5FrNRMaCzfr4Os2UeyKXSnWPIxPpj
	 6HdJuSoFqQpQw6O64gwCi38B8faeayVG2WUUM4d28XhEszsHZzNvOes6izhSbNxcGug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797109903;
	h=Received-SPF:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=+1vQozU1CO7ynXNw+4z9E20HBP3YcS2uWTBzodksTeA=;
	b=KJ7oW6iG2xD9VuMa6ijY9gqrJuTuLKXfiNU30nHcbfh8ymKmDeXINH0UA3uatBVMmlND
	 Z6zubsdsVtwXgQjq3p+DZIk3PPD9bC1omi+ZXYGibKaKrYHnwtuaCXDPUfvX/x1+Zg5FG
	 ihtUmF/vLDoi45ofFmcztiNT9IV+Mgnz5AyUiqOpJvBupfid/3GXfWtPG7SUMOtEEYhWN
	 8pDCACkM3cPTr/EXfyzo7aduCcT4pCPd//Ok36t9Dc8LqAIOzLxuRZWwAThuiGZrBJLSV
	 W9K0o//nqyVtkkazCr+sd0WzHrk+pjWiuymZXh/z90sNgRf4JxAKoJrZb5L6M4QzfRg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CgdqJtNB;
	arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=carlos@redhat.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp1.osuosl.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CgdqJtNB
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by smtp1.osuosl.org (Postfix) with ESMTPS id D6D3680C8E
	for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 21:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797109903;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=+1vQozU1CO7ynXNw+4z9E20HBP3YcS2uWTBzodksTeA=;
	b=CgdqJtNBOHKyen947lfIvPziyjc3mwUX4yOMiKRRFXzmRqG4cceXaMVehYeLPdItuRC9hk
	i+obNtyUUQ70nBgEXZp77I3+uykrJryZUmM6libeDukdbhfrQeI6NfnSD5wG5upq3I+bRD
	X/8QFSkCGVTBOoRPuPOEVXN54d2wJ48=
X-MC-Rep: binary re single
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-37-Sy_TXvY7McO_4xmzzhBP3A-1; Sat, 12 Dec 2026 21:11:38 +0000
X-MC-Unique: Sy_TXvY7McO_4xmzzhBP3A-1
X-Mimecast-MFC-AGG-ID: Sy_TXvY7McO_4xmzzhBP3A_1797109898
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b03c45677so85572085a.0
        for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 13:11:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797109898; x=1797714698;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+1vQozU1CO7ynXNw+4z9E20HBP3YcS2uWTBzodksTeA=;
        b=c7nZIUjgpAvES6ZaYMILCPdJztFUJ3Q/BIZJUhZ6YmML+w/HceUPPlEmPaah3HokIM
         svK0vk8qXaHDOTY0bAtRQt0ZzdMbIEsCc5wOQtcamVJPi9w6BHCCb6KWL5swSOVDWdmI
         hZRtFm1yOtn49iX8LkVvd7L9+KtoKWaB8skdtP+uvKqrISXZF4Ib0RpoIPBP+HG5PMDO
         QFyUVXlaZnfW9xvi1B972WWQWvXjG8OZvVBfD1NGo4pAK2+XTpmYqSOd47VlhARfG/SA
         J+wnQu24JDojTxc1Fcq0CIi95R/33QbLszHSo8G7DjONOAZXvq3knljnyA00t6Fy57VO
         dWwg==
X-Gm-Message-State: APuU4Z/7OG97U438goCha57lxs8UcLTHg54uQkaTBM8ciXA4+BTsCic3
	qnjMyQz7J6pA4ZiTVCGpRlOI+4b9R+vPqOwycZbBwQGBLbR4Nw+3UcwfnXKswv09swlLAT0WO10
	k9prv/rwZViID9BLocfnJc3S5NpbXC/Xmm6toUQpp+B9Vnc8KNeFzd6dXKR9W2XW+S75jDrwp7d
	yjGOZujfinm5Ujc0qh0uP7M62/Z2vhj/9UZdngXkysza6akh+G0UYmDw==
X-Gm-Gg: AZFdTZc4ndMsdhpNo9DrZ/o5mcGmD6eEOSqQ/uNpWi1qLjAjxFhPcHA4Qc5o0/trH2j
	k4+fiAIkGuME8oR6tieUIGvoSXnYZT1p4Cu+HRAa24yn0XhYD9n3QOf3k23VjilfnbhlnVxsNfV
	9F46B8TcjoGlt9WR2SLDCHw4C3VjGbxeZPhYVIXad3d6FJQ4IwRWKK5I5Tf5Tlkjs1U9HKSdfnC
	bfh3UsXLfHqldvgzAv7zkcsvG+dOAPCPp/iBsiqfyaxlTh8RQG3WfxQcYeYKLIn+Lfxx504Asxn
	0ehzIfHPX3gWAXhIXxmqwtQ3LN+i3/P8ExoGdMkGKql8z12AHJevkoiezxSCeSrLMRuowDloGj1
	0Dj5f/rk2kNqQUwhCvL49om4fwUx6W2w8nkw6uaaifBvWmDWKem7iNGUPrpDTDKTuLMf/GFLh0u
	t3UCZpWnufkyGUKWHl9aQQlqQ7ccbGfwPEx1B/d0rlnOZUFBAJ5EQnKo+PyOj2fTLo99bRxStji
	OBhfw==
X-Received: by 2002:a05:620a:3949:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94b0037a9c3mr369235385a.81.1797109898015;
        Sat, 12 Dec 2026 13:11:38 -0800 (PST)
X-Received: by 2002:a05:620a:3949:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94b0037a9c3mr369232585a.81.1797109897588;
        Sat, 12 Dec 2026 13:11:37 -0800 (PST)
Received: from codonell-thinkpadp16vgen1.rmtcaon.csb ([198.48.244.52])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94b78dc5eb6sm24619385a.33.2026.12.12.13.11.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:11:36 -0800 (PST)
From: Carlos O'Donell <carlos@redhat.com>
To: cti-tac@lists.linuxfoundation.org
Cc: Carlos O'Donell <carlos@redhat.com>
Subject: [PATCH v2 0/1] Adding second key for Carlos O'Donell
Date: Sat, 12 Dec 2026 16:11:07 -0500
Message-ID: <20261212211134.217588-1-carlos@redhat.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: cti-tac@lists.linuxfoundation.org
List-Id: <cti-tac.lists.linuxfoundation.org>
List-Post: <mailto:cti-tac@lists.linuxfoundation.org>
List-Help: <mailto:cti-tac+help@lists.linuxfoundation.org>
List-Subscribe: <mailto:cti-tac+subscribe@lists.linuxfoundation.org>
List-Unsubscribe: <mailto:cti-tac+unsubscribe@lists.linuxfoundation.org>
List-Owner: <mailto:cti-tac+owner@lists.linuxfoundation.org>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: EHKGfgBaZBMqcD6feMRcoZF6CmrUfx0YUTxhjlQq5C8_1797109898
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

I'm adding a second key to allow me to use my Nitrokey 3 hardware
backed key for committing to the repository.

I've signed the new commit with my previous ssh key, and I'll have
one of the TAC members review this key with me in person at the
next TAC meeting or weekly office hours. Once they confirm I'll
amend the commit to include who verified the key.

Carlos O'Donell (1):
  Add second public key for Carlos O'Donell

 allowed-signers | 1 +
 1 file changed, 1 insertion(+)

-- 
2.56.1


